<div class="container">
    <div class="row">

        <div class="col-md-4">
            <div class="card">
                <div class="card-header h-white bg-info">
                    <i class="fa fa-info-circle"></i>
                    Solliciteren op Fludge
                </div>
                <div class="card-body">
                    <p>
                        <img src="/swf/c_images/album1584/ADM.gif" align="right">
                        Alle staff leden van $Sitename staan dag en nacht voor je klaar, om ervoor te zorgen dat je het naar je zin hebt. Ze lossen problemen voor je op, zijn je beste vrienden en nemen feedback aan. Het is hun taak en doel om $Sitename veilig en gezellig te houden!
						<br><br>
                        <u>Een aantal tips om je te helpen:</u><br>
                        <i class="fa fa-arrow-right"></i> Let op je grammatica, een staff lid moet fatsoenlijk kunnen schrijven.<br>
                        <i class="fa fa-arrow-right"></i> Geef ons geen foutieve informatie, eerlijk zijn is belangrijk!<br>
                        <i class="fa fa-arrow-right"></i> We verwachten dat je minimaal 1 uur per dag online bent.<br><br>
						<u>Hier moet je rekening mee houden:</u><br>
						<i class="fa fa-arrow-right"></i> Na het versturen is je sollicitatie in behandeling genomen.<br>
						<i class="fa fa-arrow-right"></i> Er kan gevraagd worden om aanvullende informatie.<br>
						<i class="fa fa-arrow-right"></i> De datum van de uitslag verschilt, houd de Discord server in de gaten!<br>
                    </p>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card">
                <div class="card-header h-white bg-dark">
                    <i class="fa fa-envelope"></i>
                    Sollicitatieformulier
                </div>
                <div class="card-body">
                    $Alert
                    <form action="" method="post" class="row">
                        <div class="col-md-6">
                            <input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
                            <input name="gebruikersnaam" class="form-control" value="$Username" readonly />
                            <small>Fludgenaam</small>
                        </div>
						
                        <div class="col-md-6">
                            <input name="contact" class="form-control" value="" required />
                            <small>Hoe heet je op Discord?</small>
                        </div>
						
						'<div class="col-md-6" style="margin-top: 10px;">
                            <input name="leeftijd" class="form-control" value="" required />
                            <small>Hoe oud ben je?</small>
                        </div>
						<div class="col-md-12">
                            <br />
                            <textarea name="waarom" class="form-control" rows="5" required></textarea>
                            <small>Waarom moeten we jou kiezen?</small>
                        </div>
                        <div class="col-md-12">
                            <br />
                            <textarea name="content" class="form-control" rows="5" required></textarea>
                            <small>Wat is je motivatie?</small>
                            <br /><br />
                        </div>
						
                        <div class="col-md-9">
                            <select name="rank" class="form-control">
                                <option selected="true" disabled="disabled">Kies een rank!</option>
                                <?php
                                $SQL1 = CMS::$SQL->Query("SELECT id, rank_name FROM permissions WHERE id < 7 AND id > 4");
                                while ($SQL1R = $SQL1->fetch_object()) {
                                    echo '<option value="'.$SQL1R->id.'">'.$SQL1R->rank_name.'</option>';
                                }
                                ?>
                            </select>
                            <small>Voor welke rank solliciteer je?</small>
                        </div>
                        <div class="col-md-3">
                            <button type="submit" class="btn btn-success btn-block">
                                <i class="fa fa-paper-plane"></i>
                                Verstuur
                            </button>
                        </div>


                    </form>
                </div>
            </div>
        </div>

    </div>
</div>