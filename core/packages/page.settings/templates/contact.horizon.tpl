<div class="container">
    <div class="row">
        <div class="col-md-12">
            <?php if(Users::$Session->GetFromDb('mail_verified') === "0") { ?>
                <div class="alert alert-danger" role="alert">
                    <i class="fa fa-times-circle"></i>
                    Your mail is not verified. Click <a href="?verify">here</a> to verify!
                </div>
            <?php } else { ?>
            <?php } ?>
        </div>
        <div class="col-md-4">
            <div class="card">
                <div class="card-header h-white bg-primary">
                    <i class="fa fa-cog"></i> Account instellingen
                </div>
                <div class="card-body">
                    <a href="/settings/contact" class="btn btn-primary btn-block">
                        <i class="fa fa-envelope"></i> Contact instellingen
                    </a>
                    <a href="/settings/profile" class="btn btn-primary btn-block">
                        <i class="fa fa-user"></i> Profiel instellingen
                    </a>
                    <a href="/settings/password" class="btn btn-primary btn-block">
                        <i class="fa fa-lock"></i> Verander je wachtwoord
                    </a>
                </div>
            </div>
        </div>
        <div class="col-md-8">
            <div class="card">
                <div class="card-header h-white bg-dark">
                    <i class="fa fa-envelope"></i> Contact instellingen
                </div>
                <div class="card-body">
                    $Alert
                    <form action="" method="post">
                        Verander je email:
                        <input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
                        <input name="mail" type="email" class="form-control" value="<?php echo Users::$Session->GetFromDb('mail'); ?>" />
                        <?php if(Users::$Session->GetFromDb('mail_verified') === "0") { ?>
                            <small style="color:red;">Unverified!</small>
                        <?php } else { ?>
                            <small style="color:green;">Geverifeerd!</small>
                        <?php } ?>
                        <hr >
                        <input name="current_password" type="password" class="form-control" />
                        <small>Vul je huidige wachtwoord in voor de zekerheid!</small>
                        <br />
                        <button type="submit" class="btn btn-success float-right">
                            <i class="fa fa-save"></i> Sla op
                        </button>
                    </form>
                </div>
            </div>

        </div>
    </div>
</div>