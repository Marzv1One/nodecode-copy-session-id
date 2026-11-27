;;;; cell.lisp --- copy-session-id: the package this cell's definitions read in.
;;;;
;;;; Written by new-cell. The cell's code is copy-session-id.lisp beside it, in
;;;; (in-package #:marzv1one-copy-session-id); a (define-cell copy-session-id ...) there declares its
;;;; commands, tools and settings: (help :cells).

(defpackage #:marzv1one-copy-session-id
  (:use #:cl #:nodecode.kernel #:nodecode.evolved))

(in-package #:marzv1one-copy-session-id)

(define-peripheral copy-session-id :not-running t)
