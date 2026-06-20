;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Cadence SKILL Script: calculateLayoutArea.il
;;
;; Description:
;;   This script calculates the bounding box area of the currently open layout
;;   cell view in Cadence Virtuoso. It computes the width, height, and area
;;   in square micrometers (um^2) and converts it to square meters (m^2).
;;
;; Usage:
;;   1. Open the layout cell view in Virtuoso.
;;   2. Load this script in the Command Interpreter Window (CIW):
;;      load("calculateLayoutArea.il")
;;   3. Execute the procedure:
;;      calculateLayoutAreaInMeters()
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

procedure( calculateLayoutAreaInMeters()
    let( (cv bbox x_min y_min x_max y_max width height area_um2 area_m2)
        ;; Get the current layout cell view
        cv = geGetEditCellView()
        
        if( cv then
            bbox = cv~>bBox ; Get bounding box coordinates in microns
            
            if( bbox then
                ;; Extract coordinate coordinates
                ;; bbox format is: ((x_min y_min) (x_max y_max))
                x_min = car(car(bbox))
                y_min = cadr(car(bbox))
                x_max = car(cadr(bbox))
                y_max = cadr(cadr(bbox))
                
                ;; Calculate width and height in microns
                width  = abs(x_max - x_min)
                height = abs(y_max - y_min)
                
                ;; Calculate area in square micrometers
                area_um2 = width * height
                
                ;; Convert to square meters (1 um^2 = 1e-12 m^2)
                area_m2 = area_um2 * 1e-12
                
                ;; Output results to CIW
                printf("\n--- Layout Area Calculation Results ---\n")
                printf("Bounding Box: ((%g, %g), (%g, %g))\n" x_min y_min x_max y_max)
                printf("Layout Width : %g um\n" width)
                printf("Layout Height: %g um\n" height)
                printf("Layout Area  : %g um^2\n" area_um2)
                printf("Layout Area  : %g m^2 (scientific notation: %g m^2)\n" area_m2 area_m2)
                printf("----------------------------------------\n")
            else
                printf("\n[ERROR] Bounding box not found. Is the layout empty?\n")
            )
        else
            printf("\n[ERROR] No active layout cell view found. Please open layout and try again.\n")
        )
    )
)
