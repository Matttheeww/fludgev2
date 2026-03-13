<div class="container">
    <div class="row">

        <div class="col-md-4">
            <div class="card">
                <div class="card-header h-white bg-warning">
                    <i class="fa fa-bullhorn"></i>
                   Tips & Tops
                </div>
                <div class="card-body">
                   <p>
                        Feedback is erg belangrijk, wij leren graag! Laat ons daarom al je suggesties, ideeën, tips & tops weten!
						<br><br>
                        <u>Feedback versturen, hoe doe ik dat?</u><br>
                        <i class="fa fa-arrow-right"></i> Vul het formulier hiernaast zo compleet mogelijk in.<br>
                        <i class="fa fa-arrow-right"></i> Beschrijf je tips & tops duidelijk en simpel.<br>
                        <i class="fa fa-arrow-right"></i> Kritiek? Graag zelfs! Houd het wel netjes.<br><br>
						<u>Wat krijg ik ervoor terug?</u><br>
						<i class="fa fa-arrow-right"></i> Voor DE gouden tip vallen er prijzen te winnen, denk hierbij aan: een leuke badge, diamanten, ect.<br>
						<i class="fa fa-arrow-right"></i> Veel waardering en liefde voor het insturen van al je feedback!<br>
                    </p>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card">
                <div class="card-header h-white bg-dark">
                    <i class="fa fa-envelope"></i>
                    Feedbackformulier
                </div>
                <div class="card-body">
                    $Alert
                    <form action="" method="post" class="row">
                        <div class="col-md-6">
                            <input type="hidden" name="token" value="<?= $_SESSION['token'] ?>">
                            <input name="username" class="form-control" value="$Username" readonly />
                            <small>Fludgenaam</small>
                        </div>
                        <div class="col-md-6">
                            <input name="subject" class="form-control" value="" required />
                            <small>Onderwerp</small>
                        </div>
                        <div class="col-md-12">
                            <br />
                            <textarea name="content" class="form-control" rows="5" required></textarea>
                            <small>Toelichting</small>
                            <br /><br />
                        </div>
                        <div class="col-md-9">
                            <select name="category" class="form-control">
                                <option value="0">Nog geen categorie geselecteerd!</option>
                                <option value="1">Ideeën</option>
                                <option value="2">Errors en bugs</option>
                                <option value="3">Missende meubels</option>
                                <option value="4">Unban aanvraag</option>
								<option value="5">Anders</option>
                            </select>
                            <small>Kies een categorie</small>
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