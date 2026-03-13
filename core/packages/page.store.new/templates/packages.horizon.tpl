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
                        <h4>Rare pakketen </h4>
                        <hr />
						 <?php echo AlertNoTitle::Danger('Hier werken we nog aan.'); ?>
                       
                        
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                  <div class="card">
                        <div class="card-body">
                            <i class="fa fa-info-circle"></i>
                            Je hebt nu <strong><?php echo Users::$Session->GetFromDb('pixels'); ?></strong> muntjes.
                        </div>
                    </div>
                  
        </div>

    </div>
</form>