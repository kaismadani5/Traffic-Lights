;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-reader.ss" "lang")((modname TrafficLights) (read-case-sensitive #t) (teachpacks ()) (htdp-settings #(#t constructor repeating-decimal #f #t none #f () #t)))
(require 2htdp/image)
(require 2htdp/universe)

;; Traffic Lights 

;; =================
;; Constants:
(define WIDTH 20)
(define HEIGHT 60)

(define MTS (empty-scene WIDTH HEIGHT "black"))

;; =================
;; Data definitions:

;; LightStatus is one of:
;; - "red"
;; - "yellow"
;; - "green"
;; interp. represent the 3 colors of traffic lights
;;<Examples redundant>

#;
(define (fn-for-LightStatus ls)
  (cond [(string=? ls "red") (...)]
        [(string=? ls "yellow") (...)]
        [(string=? ls "green") (...)]))

;; Template rules:
;; - atomic distinct : "red"
;; - atomic distinct : "yellow"
;; - atomic distinct : "green"

;; =================
;; Functions:

;; LightStatus -> LightStatus
;; start the world with (main LightStatus) 
;; 
(define (main LightStatus)
  (big-bang LightStatus                   ; LightStatus
            (on-tick   change-color 1.5)     ; LightStatus -> LightStatus
            (to-draw   render)))   ; LightStatus -> Image
            ;;(stop-when ...)      ; LightStatus -> Boolean
            ;;(on-mouse  ...)      ; LightStatus Integer Integer MouseEvent -> LightStatus
            ;;(on-key    ...)))    ; LightStatus KeyEvent -> LightStatus

;; LightStatus -> LightStatus
;; change the color
(check-expect (render "red") (place-image (above (circle 10 "outline" "red")
                                                 (circle 10 "solid" "yellow")
                                                 (circle 10 "outline" "green"))
                                          (/ WIDTH 2)
                                          (/ HEIGHT 2)
                                          MTS))
(check-expect (render "yellow") (place-image (above (circle 10 "outline" "red")
                                                 (circle 10 "outline" "yellow")
                                                 (circle 10 "solid" "green"))
                                          (/ WIDTH 2)
                                          (/ HEIGHT 2)
                                          MTS))
(check-expect (render "green") (place-image (above (circle 10 "solid" "red")
                                                 (circle 10 "outline" "yellow")
                                                 (circle 10 "outline" "green"))
                                          (/ WIDTH 2)
                                          (/ HEIGHT 2)
                                          MTS))

    
(define (render ls)
    (cond [(string=? ls "red") (place-image (above (circle 10 "outline" "red")
                                                 (circle 10 "solid" "yellow")
                                                 (circle 10 "outline" "green"))
                                          (/ WIDTH 2)
                                          (/ HEIGHT 2)
                                          MTS)]
          [(string=? ls "yellow") (place-image (above (circle 10 "outline" "red")
                                                 (circle 10 "outline" "yellow")
                                                 (circle 10 "solid" "green"))
                                          (/ WIDTH 2)
                                          (/ HEIGHT 2)
                                          MTS)]
          [(string=? ls "green") (place-image (above (circle 10 "solid" "red")
                                                 (circle 10 "outline" "yellow")
                                                 (circle 10 "outline" "green"))
                                          (/ WIDTH 2)
                                          (/ HEIGHT 2)
                                          MTS)]))


;; LightStatus -> Image
;; create 3 circles on top of each other representing the light status
                                          
(check-expect (change-color "red") "yellow")
(check-expect (change-color "yellow") "green")
(check-expect (change-color "green") "red")

;(define (render ls) 0)

(define (change-color ls)
  (cond [(string=? ls "red") "yellow"]
        [(string=? ls "yellow") "green"]
        [(string=? ls "green") "red"]))




