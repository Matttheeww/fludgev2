<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item active">Dashboard</li>
</ol>

<div class="container-fluid">
    <div class="row">
        <div class="col-md-8">
            <div class="card">
                <div class="card-header">
                    <i class="fa fa-bars"></i> Welkom in $SitenameASE!
                </div>
                <div class="card-body">
                    Hey $Username! Welkom in $SitenameASE!
                    <br /><br />
                    ASE staat voor All Seeing Eye, een oog dat alles registreert en ziet! In dit gedeelte van de website kun je belangrijke dingen  beheren, denk aan het nieuws, chatlogs, verbannen leden, feedback, sollicitaties lezen etc. 
					<br /><br />
					Voordat je besluit om een domme actie te ondernemen, houdt in je achterhoofd dat álles wat je doet geregistreerd wordt en direct bij de developers terecht komt.
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <center>
                        Totaal $Sitename's: <?php echo CMS::$SQL->Query("SELECT id FROM users")->num_rows; ?>
                    </center>
                    <canvas id="online-stats"></canvas>
                </div>
            </div>
            <div class="card">
                <div class="card-header">
                    <i class="fa fa-bars"></i> Activiteiten logs
                </div>
                <div class="card-body">
                    <?php
                    $SQL1 = CMS::$SQL->Query("SELECT * FROM ase_logs ORDER BY timestamp DESC LIMIT 3");
                    while ($SQL1R = $SQL1->fetch_object()) {
                        echo '
                            <div class="row">
                                <div class="col-md-12">
                                    <strong><i class="fa fa-info-circle"></i> '.$SQL1R->information.'</strong>
                                </div>
                                <div class="col-md-4">
                                    <i class="fa fa-user"></i> '.Users::Id2Name($SQL1R->user_id).'
                                </div>
                                <div class="col-md-8">  
                                    <i class="fa fa-clock"></i> '.Site::Date($SQL1R->timestamp).'
                                </div>
                                <div class="col-md-12">
                                    <hr />
                                </div>
                            </div>
                            ';
                    }
                    ?>
                </div>
            </div>
        </div>
    </div>
</div>