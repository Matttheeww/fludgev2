<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Private chatlogs</li>
</ol>

<div class="container-fluid">
    <div class="card">
        <div class="card-body">
            <form action="" method="post" class="row">
                <div class="col-md-12">
                    <button type="submit" class="btn btn-success">
                        <i class="fa fa-save"></i> Save!
                    </button>
                    <input name="edit" value="set" type="hidden" />
                    <hr />
                </div>

                <?php
                $url = substr(CMS::$Router->Request->SubUrls[0], 1);
                $SQL1 = CMS::$SQL->Query("SELECT * FROM permissions WHERE id = $url LIMIT 1");
                while ($SQL1R = $SQL1->fetch_assoc()) {
                    foreach($SQL1R as $column => $value) {
                        echo '
                        <div class="col-md-6">
                            <small>'.$column.'</small>
                            <input name="'.$column.'" class="form-control" value="'.$value.'" />
                            <br />
                        </div>
                        ';
                    }
                }
                ?>
            </form>
        </div>
    </div>
</div>