<body class="app flex-row align-items-center  pace-done"><div class="pace pace-inactive"><div class="pace-progress" data-progress-text="100%" data-progress="99" style="transform: translate3d(100%, 0px, 0px);">
        <div class="pace-progress-inner"></div>
    </div>
    <div class="pace-activity"></div></div>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card-group">
                <div class="card p-4">
                    <div class="card-body">
                        <form action="" method="post">
                            <h1>Authentication</h1>
                            <p class="text-muted">Getting started..</p>
                            <hr />
                            <form action="" method="post">
                                <center>
                                    <img src="$QRCode"/>
                                </center>
                                <br />
                                <input type="hidden" name="secret_key" value="$Secret" />
                                <div class="input-group margin">
                                    <input name="auth_code" type="password" class="form-control" placeholder="Authentication code...">

                                    <span class="input-group-btn">
                                        <input type="submit" class="btn btn-primary" value="Continue" />
                                    </span>
                                </div>
                            </form>
                    </div>
                </div>
                <div class="card text-white bg-primary py-5 d-md-down-none" style="width:44%">
                    <div class="card-body text-center">
                        <div>
                            <h2>$SitenameASE</h2>
                            <p>
                                In order to protect $Sitename against actions executed by people who should not have access to your account we have chosen
                                to make use of a double authentication method.
                            </p>
                            <button class="btn btn-primary active mt-3" type="button" data-toggle="modal" data-target="#tutorial">How to continue</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="tutorial" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">How to set up 2FA</h4>
                <button class="close" type="button" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">×</span>
                </button>
            </div>
            <div class="modal-body">
                <ol>
                    <li>You need your phone for this, open your app/play-store and search for "Google Authenticator"</li>
                    <li>Install that application and open it.</li>
                    <li>After opening the app you will be asked to scan the barcode showed on this page</li>
                    <li>The application on your phone will give you a 6-digit code which changes every once in a while, fill it in.</li>
                    <li>You now are able to log in safely.</li>
                </ol>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary" type="button" data-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

</body>
