(in-package #:marzv1one-copy-session-id)

(defun copy-current-session-id (args session-id)
  "/copy-session-id => copy this session's ID and report whether it worked."
  (declare (ignore args))
  (uiop:with-temporary-file (:pathname path :suffix ".txt")
    (with-open-file (stream path :direction :output :if-exists :supersede
                                   :external-format :utf-8)
      (write-string session-id stream))
    (multiple-value-bind (output error-output code)
        (uiop:run-program
         (list "powershell" "-NoProfile" "-Command"
               (format nil "Get-Content -Raw -Encoding UTF8 '~A' | Set-Clipboard"
                       (uiop:native-namestring path)))
         :output :string :error-output :string :ignore-error-status t)
      (declare (ignore output error-output))
      (if (zerop code)
          "Copied this session's ID to the clipboard."
          "Couldn't copy the session ID to the clipboard."))))

(define-cell copy-session-id
  (:section ("copy-session-id"))
  (:command "copy-session-id" 'copy-current-session-id
            :description "Copy the current session ID to the clipboard"))
