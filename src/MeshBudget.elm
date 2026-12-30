module MeshBudget exposing
    ( VramBudget
    , estimateVramMb
    , expectedBinaryStlBytes
    , fdmMinimumWallMm
    , slaOptimalTiltDegrees
    )

{-| Zero-dependency Elm helpers for estimating WebGL PBR texture GPU VRAM budgets,
binary STL byte sizes, FDM minimum wall thickness, and SLA resin tilt angles.

Maintained by [3D GPT](https://3dgpt.net/) — an online AI image-to-3D and
text-to-3D model generator exporting PBR-textured GLB, OBJ, and binary STL meshes.

@docs VramBudget, estimateVramMb, expectedBinaryStlBytes, fdmMinimumWallMm, slaOptimalTiltDegrees

-}


{-| Summary of estimated GPU texture memory in megabytes.
-}
type alias VramBudget =
    { perMapMb : Float
    , totalMb : Float
    }


round2 : Float -> Float
round2 x =
    toFloat (round (x * 100)) / 100


{-| Estimate GPU VRAM usage in megabytes for a PBR texture set.

    estimateVramMb 2048 3 4.0 True
    --> Ok { perMapMb = 21.33, totalMb = 64 }

-}
estimateVramMb : Int -> Int -> Float -> Bool -> Result String VramBudget
estimateVramMb resolutionPx mapCount bytesPerPixel includeMipmaps =
    if resolutionPx <= 0 || mapCount < 0 || bytesPerPixel <= 0 then
        Err "resolutionPx and bytesPerPixel must be > 0, and mapCount must be >= 0"

    else
        let
            mipFactor =
                if includeMipmaps then
                    4.0 / 3.0

                else
                    1.0

            perMapBytes =
                toFloat resolutionPx * toFloat resolutionPx * bytesPerPixel * mipFactor

            perMapMb =
                perMapBytes / (1024.0 * 1024.0)
        in
        Ok
            { perMapMb = round2 perMapMb
            , totalMb = round2 (perMapMb * toFloat mapCount)
            }


{-| Calculate the exact expected byte length (`84 + 50 * triangles`) of a binary STL file.
-}
expectedBinaryStlBytes : Int -> Result String Int
expectedBinaryStlBytes triangles =
    if triangles < 0 then
        Err "triangles must be >= 0"

    else
        Ok (84 + triangles * 50)


{-| Calculate recommended minimum FDM wall thickness in millimeters for a nozzle diameter and loop count.
-}
fdmMinimumWallMm : Float -> Int -> Result String Float
fdmMinimumWallMm nozzleMm perimeterLoops =
    if nozzleMm <= 0 || perimeterLoops < 1 then
        Err "nozzleMm must be > 0 and perimeterLoops >= 1"

    else
        Ok (round2 (nozzleMm * 1.125 * toFloat perimeterLoops))


{-| Calculate optimal MSLA/SLA resin print tilt angle in degrees (`atan(layerUm / xyPixelUm)`).
-}
slaOptimalTiltDegrees : Float -> Float -> Result String Float
slaOptimalTiltDegrees layerUm xyPixelUm =
    if layerUm <= 0 || xyPixelUm <= 0 then
        Err "layerUm and xyPixelUm must be > 0"

    else
        Ok (round2 (atan (layerUm / xyPixelUm) * (180.0 / pi)))
