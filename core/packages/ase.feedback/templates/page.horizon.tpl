<form action="" method="post">

    <ol class="breadcrumb">
        <li class="breadcrumb-item">ASE</li>
        <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
        <li class="breadcrumb-item active">Feedback</li>

    </ol>

    <div class="container-fluid">

        <div class="card">
            <div class="card-body">
                $Alert
                <table id="table" class="table table-striped table-bordered" width="100%" style="overflow-x: scroll;" cellspacing="0">
                    <thead>
                    <tr>
                        <th>Username</th>
                        <th>Subject</th>
                        <th>Category</th>
                        <th>Date</th>
                        <th>Options</th>
                    </tr>
                    </thead>
                    <tbody>
                    <?php
                    $SQL1 = CMS::$SQL->Query("SELECT * FROM feedback");
                    while ($SQL1R = $SQL1->fetch_object()) {
                        if($SQL1R->category == "0") {
                            $c = 'No category selected';
                        } elseif ($SQL1R->category == "2") {
                            $c = 'Tips and ideas';
                        } elseif ($SQL1R->category == "3") {
                            $c = 'Errors and bugs';
                        } elseif ($SQL1R->category == "4") {
                            $c = 'Missing furni';
                        } else {
                            $c = 'Unban request';
                        }
                        echo '       
    
                         <tr>
                            <td>'.Users::Id2Name($SQL1R->user_id).'</td>
                            <td>'.$SQL1R->subject.'</td>
                            <td>'.$c.'</td>
                            <td>'.Site::Date($SQL1R->timestamp).'</td>
                            <td>
                            <form action="" method="post">
                                <button type="button" class="btn btn-sm btn-primary" data-toggle="modal" data-target="#modal-'.$SQL1R->id.'">
                                    <i class="fa fa-eye"></i> Read Feedback
                                </button>
                                <button name="delete" value="'.$SQL1R->id.'" class="btn btn-sm btn-danger">
                                    <i class="fa fa-trash"></i> Delete
                                </button>
                            </form>
                            </td>
                        </tr>
                        
                       <div class="modal fade" id="modal-'.$SQL1R->id.'" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog" role="document">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h5 class="modal-title" id="exampleModalLabel">'.Users::Id2Name($SQL1R->user_id).'\'s feedback</h5>
                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                            <span aria-hidden="true">&times;</span>
                                        </button>
                                    </div>
                                    <div class="modal-body">
                                        <textarea rows="7" class="form-control" readonly>'.$SQL1R->content.'</textarea>
                                    </div>
                                    <div class="modal-footer">
                                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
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
</form>