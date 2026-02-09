(lang dune 3.11)
(name send_mail)
(version 0.1.0)
(generate_opam_files true)

(license MIT)
(authors "Odinaka Joy")
(maintainers "dinakajoy@gmail.com")
(source (github dinakajoy/authentication_system_using_ocaml ))

(package
 (name send_mail)
 (synopsis "A simple email sending application in OCaml")
 (description "A simple OCaml application that sends emails using the mrmime and colombe libraries, with TLS support for secure email transmission.")
 (depends
  (ocaml (>= 5.4.0))
  dune
  mrmime
  colombe
  lwt
  tls
  lwt_ssl
 ))
