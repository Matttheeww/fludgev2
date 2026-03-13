<div class="container">
    <div class="row">
        <div class="col-md-12"><br /><br /><br /></div>
        <div class="col-md-3"></div>
        <div class="col-md-6">
            <center>
                <div class="card">
                    <div class="card-header bg-danger h-white">
                        <i class="fa fa-ban"></i> Je bent verbannen
                    </div>
                    <div class="card-body">
                        Hey, $Username.<br /><br />
                        Je bent verbannen van Fludge Hotel met de volgende reden:<br />
                        <b>$ban_reason</b>
                        <br /><br />
                        Je ban verloopt op: $ban_expire.
                        <?php if(Users::SessionHasRank(1)) { ?>
                            <br /><a href="/logout">Uitloggen</a>
                        <?php } ?>
                        <hr />
                        <img src="https://i.imgur.com/O3DHIA5.gif" />
                    </div>
                </div>
            </center>
        </div>
        <div class="col-md-3"></div>

    </div>
</div>