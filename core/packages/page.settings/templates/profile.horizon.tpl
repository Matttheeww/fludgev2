<div class="container">
    <div class="row">
        <div class="col-md-12">

        </div>
        <div class="col-md-4">
                       <div class="card">
                <div class="card-header h-white bg-primary">
                    <i class="fa fa-cog"></i> Account instellingen
                </div>
                <div class="card-body">
                    <a href="/settings/contact" class="btn btn-primary btn-block">
                        <i class="fa fa-envelope"></i> Contact settings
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
                    <i class="fa fa-user"></i> Profiel instellingen
                </div>
                <div class="card-body">
                    $Alert
                    <form action="" method="post">
                        Een stukje over jezelf:
                        <textarea name="biography" class="form-control" rows="5"><?php echo Users::$Session->GetFromDb('profile_bio'); ?></textarea>
                        Je favoriete YouTube filmpje:
                        <input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
                        <input name="youtube" class="form-control" value="<?php echo Users::$Session->GetFromDb('profile_youtube'); ?>" />
                        <hr />
                        
                        <input name="current_password" type="password" class="form-control" />
                        <small>Vul hier je voor de zekerheid je wachtwoord in!</small>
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