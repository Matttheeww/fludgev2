<body class="app flex-row align-items-center  pace-done"><div class="pace  pace-inactive"><div class="pace-progress" data-progress-text="100%" data-progress="99" style="transform: translate3d(100%, 0px, 0px);">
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
                            <p class="text-muted">Please login in order to continue.</p>
                            <hr />
                            $Alert
                            <?php if(Users::$Session->GetFromDb('secret_key_2') === '-') { ?>
                                <?php echo newAlert::Execute('danger', 'ASE permissions has not been set up yet. Contact any developer'); ?>
                            <?php } else { ?>
                                <div class="input-group mb-4">
                                    <div class="input-group-prepend">
                                    <span class="input-group-text">
                                        <i class="icon-lock"></i>
                                    </span>
                                    </div>
                                    <input name="auth" class="form-control" type="password" placeholder="Authentication code">
                                </div>
                                <div class="row">
                                    <div class="col-6">
                                        <button class="btn btn-primary px-4" type="submit">Continue!</button>
                                    </div>
                                    <div class="col-6 text-right">
                                        <!--                                <button class="btn btn-link px-0" type="button"></button>-->
                                    </div>
                                </div>
                            <?php } ?>
                        </form>
                    </div>
                </div>
                <div class="card text-white bg-primary py-5 d-md-down-none" style="width:44%">
                    <div class="card-body text-center">
                        <div>
                            <h2>$SitenameASE</h2>
                            <p>
                                Please identify yourself using our two-factor authentication. If you have
                                trouble logging in, do not hesitate to contact any developer.
                                <br /><br />
                                Your IP address:
                                <br /><?php echo CMS::GetIpAddress(); ?>
                            </p>
<!--                            <button class="btn btn-primary active mt-3" type="button">Register Now!</button>-->
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</body>