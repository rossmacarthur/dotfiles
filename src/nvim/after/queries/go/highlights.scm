;; extends

; Capture these with a higher priority than LSP readonly
([(true) (false) (nil) (iota)] @boolean
  (#set! priority 130))

; Capture nil as a boolean in a type expression
((type_identifier) @boolean
  (#eq? @boolean "nil")
  (#set! priority 130))
