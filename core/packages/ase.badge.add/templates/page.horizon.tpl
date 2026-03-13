<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Voeg badge toe</li>
</ol>


<div class="container-fluid">
    <div class="card">
        <div class="card-body">

            <form action="" method="post" enctype="multipart/form-data" class="row">
                <div class="col-md-6">
                    <input name="badge_name" class="form-control" />
                    <small>Badge titel</small>
                    <br /><br />
                    <input name="badge_desc" class="form-control" />
                    <small>Badge beschrijving</small>
                </div>
                <div class="col-md-6">
                    <div class="form-group">
                        <label>Kies een bestand</label>
                        <input name="badge_file" type="file" class="form-control-file" />
                    </div>
                </div>
                <div class="col-md-12">
                    <br />
                    <button type="submit" class="btn btn-success">
                        <i class="fa fa-save"></i>
                        Sla op
                    </button>
                </div>
            </form>

        </div>
    </div>
</div>