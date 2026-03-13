<form method="post" action="">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="store-navigation" style="background-color: white; padding: 10px; border-radius: 5px;">
                    <a href="/store" class="btn btn-sm btn-primary">Muntjes</a>
                    <a href="/store/diamonds" class="btn btn-sm btn-info">Diamanten</a>
                    <a href="/store/packages" class="btn btn-sm btn-success">Rare pakketen</a>
                    <a href="/store/vip" class="btn btn-sm btn-warning">$Sitename VIP</a>
                   <a href="/store/customs" class="btn btn-sm btn-danger">Hoofdbadge</a>
					<a href="/store/statue" class="btn btn-sm btn-primary">Standbeeld</a>

                </div>
                <br />
                $Alert
            </div>

            <div class="col-md-8">
                <div class="card">
                    <div class="card-body">
                        <h4>$Sitename VIP</h4>
                        <hr />
                        <p>
                            <img src="/core/assets/images/vip_image.gif" align="right">
                           VIP brengt een ton met voordelen met zich mee! Om te beginnen met de grote VIP catalogus vol met rares en customs. 
						   Hier volgt een grotere lijst:
                            <br />
                            <ul>
                               
								<li>Als VIP lid heb je een [ VIP ] status voor je naam in het hotel met een exclusieve kleur.</li>
                                <li>Elke maand voegen we meubels toe aan de VIP catalogus, deze zijn alleen voor VIP leden beschikbaar.</li>
								<li>Je kan aanvraag doen tot meubels die je graag in de catalogus zou willen zien.</li>
								<li>Een exclusieve badge.</li>
                                <li>Je krijgt toegang tot exclusieve commands! Zoals: faceless, fastwalk, moonwalk, mimic, super pull, transform, hoverboard, kiss, hug, nuke en slime!</li>
                            </ul>
                        </p>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body">
                            <i class="fa fa-info-circle"></i>
                        VIP kost 300 muntjes. Je hebt er nu <i class="fa fa-coins"></i> <strong><?php echo Users::$Session->GetFromDb('pixels'); ?></strong>!
                        </div>
                    </div>
                    <br />
                    <div class="card">
                        <div class="card-header h-white bg-primary">
                            <i class="fa fa-shopping-cart"></i>
                            Koop VIP
                        </div>
                        <div class="card-body">
                            <input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
                            <input name="username" class="form-control" placeholder="$Sitename-username" value="$Username" required />
                            <small>$Sitename naam</small>
                            <hr />
                            <button type="submit" class="btn btn-success float-right">
                                <i class="fa fa-check-square"></i> koop nu!
                            </button>
                        </div>
                    </div>
                </div>

            </div>
        </div>

    </div>
</form>