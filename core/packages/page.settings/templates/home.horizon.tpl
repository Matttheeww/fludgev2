<div class="container">
    <div class="row">
        <div class="col-md-4">
            <div class="card">
                <div class="card-header h-white bg-success">
                    <i class="fa fa-palette"></i> Thema
                </div>
                <div class="card-body">
                    <form action="" method="post">
                        <input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
                        <select name="theme" class="form-control" required>
                            <?php
                            echo '<option value="'.Users::$Session->GetFromDb('theme').'" selected>'.ucfirst(Users::$Session->GetFromDb('theme')).'</option>';
                            ?>
                            <option value="" disabled>--------------</option>
                            <option value="default">Standaard</option>
                            <option value="cerulean">Cerulean</option>
                            <option value="darkly">Darkly</option>
                            <option value="litera">Litera</option>
                            <option value="materia">Materia</option>
                            <option value="sandstone">Sandstone</option>
                            <option value="slate">Slate</option>
                            <option value="superhero">Superhero</option>
                            <option value="cosmo">Cosmo</option>
                            <option value="flatly">Flatly</option>
                            <option value="lumen">Lumen</option>
                            <option value="minty">Minty</option>
                            <option value="simplex">Simplex</option>
                            <option value="solar">Solar</option>
                            <option value="united">United</option>
                            <option value="cyborg">Cyborg</option>
                            <option value="journal">Journal</option>
                            <option value="lux">Lux</option>
                            <option value="pulse">Pulse</option>
                            <option value="sketchy">Sketchy</option>
                            <option value="spacelab">Spacelab</option>
                            <option value="yeti">Yeti</option>
                        </select>
                        <small>Kies een thema!</small>
                        <br />
                        <button type="submit" class="btn btn-success float-right">Sla op</button>
                    </form>
                </div>
            </div>
            <br />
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
                    <i class="fa fa-info-circle"></i> Informatie
                </div>
                <div class="card-body">
                    <p>
                        <img align="left" style="margin: 0px 10px 0px 0px" src="/core/assets/images/frank_info.gif">
                        <b>Hey!</b>
                        <br>
                        Op deze pagina kun je je account instellingen aanpassen, om een voorbeeld te geven kun je informatie over jezelf schrijven, je mail of wachtwoord aanpassen of zelfs je favoriete youtube filmpje showen!
						<br><br><br>
                        <u>Voordat je verder gaat rondkijken zijn hier een aantal tips:</u>
                        <br>
                        <i class="fa fa-arrow-right"></i> Wees er zeker van dat niemand met je mee kijkt als je je wachtwoord aanpast.<br>
                        <i class="fa fa-arrow-right"></i> Plaats geen ongepaste of 18+ dingen in je persoonlijke informatie, dit kan tot een ban zorgen.<br>
                        <i class="fa fa-arrow-right"></i> We adviseren je om je wachtwoord <b>nooit</b> met iemand te delen.
                    </p>
                </div>
            </div>
        </div>
    </div>
</div>