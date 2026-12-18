---
name: "r-file-handling"
description: "Load before downloading a chemical structure image with the Chemical Insights API R SDK, or before using the data_file argument on any operation. Covers what the image operation returns for PNG (a raw vector) and SVG (needs .parse = FALSE), writing it to disk, showing it in Shiny/R Markdown, and how data_file writes a response — before decoding, so it exists even when the call then fails."
---

# Files with the Chemical Insights API R SDK

The API has no uploads. Two things touch files: the **structure image** operation, and the **`data_file`** argument every operation takes.

## The structure image

`api$chemical_image_api$chemical_get_image_by_cichem_id(cichem_id, type = NULL, data_file = NULL, ..., .parse = TRUE)` — `GET /chemical/image/by-cichem-id/{cichemId}`. It needs no API key. `type` is `"png"` (the default) or `"svg"`, as a string.

| `type` | `<op>()` returns | How to get the image |
| --- | --- | --- |
| `"png"` (or unset) | the PNG as a **raw vector** | write it: `writeBin(png, "x.png")`, or pass `data_file` |
| `"svg"` | — aborts: `ApiException`, `"Failed to deserialize response"`, status `200` (the SDK tries to read the SVG as JSON) | pass **`.parse = FALSE`**: it returns the SVG as one string |

```r
# PNG
png <- api$chemical_image_api$chemical_get_image_by_cichem_id("CICHEM000200014")
writeBin(png, "pfoa.png")

# or straight to disk
api$chemical_image_api$chemical_get_image_by_cichem_id("CICHEM000200014", data_file = "pfoa.png")

# SVG
svg <- api$chemical_image_api$chemical_get_image_by_cichem_id("CICHEM000200014", type = "svg", .parse = FALSE)
writeLines(svg, "pfoa.svg")
```

For the bytes with the headers (`content-type`, caching headers), use `chemical_get_image_by_cichem_id_with_http_info(...)`: `$response` is the raw body whatever the type, `$headers[["content-type"]]` says which one came back.

Search results say whether a chemical has an image — `hasStructureImage` on each hit; check it before asking. Any error status arrives as an `ApiException` (`r-error-handling`).

### Showing it

- **R Markdown / Quarto**: write the file, then `knitr::include_graphics("pfoa.png")`.
- **Shiny**: `renderImage()` with a temp file — `f <- tempfile(fileext = ".png"); writeBin(png, f); list(src = f, contentType = "image/png")` and `deleteFile = TRUE`. For SVG, `renderUI(HTML(svg))` inlines it (sanitize nothing — it comes from the API, but treat it as markup you are inserting).
- **Plots**: `png::readPNG(png)` reads the raw vector directly into an array for `grid::grid.raster()` or `ggplot2::annotation_raster()`.

## `data_file` — writing any response to disk

Every operation takes `data_file`: on a **2xx**, the response body is written to that path. How:

- If the body looks binary, it is written byte for byte (`writeBin`).
- Otherwise it is decoded as text and written with `write()`.
- It happens **before** decoding, so with `.parse = TRUE` a response the model cannot read is still on disk when the call aborts with `"Failed to deserialize response"`.
- On an error status nothing is written; an existing file at the path is overwritten on success.

It is a convenience for saving a raw response — an archive of what the API returned, a fixture for tests (`r-testing`). To save data for analysis, prefer writing what you built from it (`readr::write_csv(df, ...)`, `saveRDS()`), which you control.

Never point `data_file` at a path built from user input in a Shiny or Plumber app without restricting it to a directory you own.
