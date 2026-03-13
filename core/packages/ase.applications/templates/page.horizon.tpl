
<ol class="breadcrumb">
    <li class="breadcrumb-item">ASE</li>
    <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
    <li class="breadcrumb-item active">Applications</li>

</ol>

<div class="container-fluid">
    <div class="card">
        <div class="card-body">
            $Alert
            <table id="table" class="table table-striped table-bordered" width="100%" style="overflow-x: scroll;" cellspacing="0">
                <thead>
                <tr>
                    <th>Naam</th>
                    <th>Heeft gesolliciteerd voor</th>
                    <th>Datum</th>
                    <th>Opties</th>
                </tr>
                </thead>
                <tbody>
                <?php
                $SQL1 = CMS::$SQL->Query("SELECT * FROM applications");
                while ($SQL1R = $SQL1->fetch_object()) {
                    echo '
                         <tr>
                            <td>'.Users::Id2Name($SQL1R->user_id).'</td>
                            <td>'.Users::rankName(($SQL1R->rank_id)).'</td>
                            <td>'.Site::Date($SQL1R->timestamp).'</td>
                            <td>
                            <form action="" method="post">
                                <a href="#" class="btn btn-sm btn-primary" data-toggle="modal" data-target="#modal-'.$SQL1R->id.'">
                                    <i class="fa fa-eye"></i> Lees sollicitatie
                                </a>
                                <button name="delete" value="'.$SQL1R->id.'" class="btn btn-sm btn-danger"><i class="fa fa-trash"></i> Verwijder</button>
                            </form>
                            </td>
                        </tr>
                                  
                        <div class="modal fade" id="modal-'.$SQL1R->id.'">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h5 class="modal-title" id="exampleModalLabel">'.Users::Id2Name($SQL1R->user_id).'\'s sollicitatie</h5>
                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                            <span aria-hidden="true">&times;</span>
                                        </button>
                                    </div>
                                    <div class="modal-body">
                                        <div class="row">
                                            <div class="col-md-6">
                                                <input class="form-control" value="'.Users::rankName(($SQL1R->rank_id)).'" disabled />
                                                <small>Heeft gesolliciteerd voor</small>
                                            </div>
                                            <div class="col-md-6">
                                                <input class="form-control" value="'.$SQL1R->contact.'" disabled />
                                                <small>Discord naam</small>
                                            </div>
											<br /><br /><br />
											<div class="col-md-6">
                                                <input class="form-control" value="'.$SQL1R->leeftijd.'" disabled />
                                                <small>Leeftijd</small>
                                            </div>
                                            <div class="col-md-12">
                                                <br />
                                                <textarea rows="8" class="form-control" disabled>'.$SQL1R->content.'</textarea>
												<small>Motivatie</small>
                                            </div>
											<div class="col-md-12">
                                                <br />
                                                <textarea rows="8" class="form-control" disabled>'.$SQL1R->waarom.'</textarea>
												<small>Waarom hem/haar</small>
                                            </div>
                                        </div>
                                     </div>
                                    <div class="modal-footer">
                                        <button type="button" class="btn btn-default pull-left" data-dismiss="modal">Sluit</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                        ';
                }
                ?>
                </tbody>
            </table>
        </div>
    </div>
</div>
