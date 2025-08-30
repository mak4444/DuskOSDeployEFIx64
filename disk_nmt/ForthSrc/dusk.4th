
 xcode sheader  ' COUNT abscall,  ' SHEADER absjmp,

: 2SPF COUNT SHEADER COMPILE, EXIT, ;

 xcode >spf_  ' COUNT abscall,
 ' SHEADER abscall, ' , absjmp,

 xcode >spf ' 2SPF absjmp,

 xcode .ttt  ' COUNT abscall, ' TYPE absjmp,

 xcode evaluate  ' COUNT abscall, ' EVALUATE absjmp,
\ ' efirtype "EFI." >spf

\ ' .free ".FREE" >spf
\ ".FREE" .ttt

\  "WORDS0" evaluate

