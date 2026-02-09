open Lwt.Infix

let date =
  let now = Option.get (Ptime.of_float_s 1619454050.0) in
  Date.of_ptime ~zone:Date.Zone.GMT now

let my_mail =
  let open Mailbox in
  Local.[ w "dinakajoy" ]
  @ Domain.(domain, [ a "gmail"; a "com" ])

let subject =
  let open Unstructured.Craft in
  compile [ v "A"; sp 1; v "Simple"; sp 1; v "Email" ]

let send_email ~smtp_host ~port ~username ~password =
  let headers =
    let open Header in
    empty
    |> add Field_name.date Field.(Date, date)
    |> add Field_name.subject Field.(Unstructured, subject)
    |> add Field_name.from Field.(Mailboxes, [ my_mail ])
    |> add (Field_name.v "To")
       Field.(Addresses, Address.[ mailbox romain_calascibetta ]) in

  let content =
    Mrmime.Content.text "Hello 👋\nThis was sent from OCaml!"
  in

  let mail =
    Mrmime.Mail.v headers content
  in

  Lwt_io.with_connection
    (Unix.ADDR_INET (Unix.inet_addr_of_string smtp_host, port))
    (fun (ic, oc) ->
      Colombe.Smtp_lwt.send
        ~domain
        ~auth:(`Plain (username, password))
        ~ic
        ~oc
        mail
    )
