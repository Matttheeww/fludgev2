<form action="" method="post">

    <ol class="breadcrumb">
        <li class="breadcrumb-item">ASE</li>
        <li class="breadcrumb-item"><a href="/ase/dashboard">Dashboard</a></li>
        <li class="breadcrumb-item"><a href="/ase/news">News Articles</a></li>
        <li class="breadcrumb-item active">Write Article</li>
    </ol>

    <div class="container-fluid">

        <input name="image" type="hidden" id="select_image_input" value="/core/assets/news_images/45mei_TopStory.gif">
        <div class="card">
            <div class="card-body">
                <div class="row">
                    <div class="col-md-12">
                        <h2>Write an article</h2>
                        $Alert
                        <hr />
                    </div>
                    <div class="col-md-8">
                        <div class="row">
                            <div class="col-md-6">
                                <input name="title" value="" class="form-control" required />
                                <small>Fill in an title here...</small>
                            </div>
                            <div class="col-md-6">
                                <select name="comments" class="form-control">
                                    <option value="0">Disabled</option>
                                    <option value="1">Enabled</option>
                                </select>
                                <small>Comments</small>
                            </div>
                            <div class="col-md-12">
                                <br />
                                <textarea id="editor" name="content"></textarea>
                                <small>News content</small>
                            </div>
                        </div>


                    </div>
                    <div class="col-md-4">
                        <a href="#" data-toggle="modal" data-target="#news-image">
                            <center>
                                <img class="newsimagefinal" src="/core/assets/news_images/45mei_TopStory.gif" style="width:100%; margin:auto;"/>
                            </center>
                        </a>
                        <small>Choose an image</small>
                        <hr />
                        <button type="submit" class="btn btn-success">
                            <i class="fa fa-save"></i>
                            Publish!
                        </button>
                        <a href="" class="btn btn-danger">
                            <i class="fa fa-trash"></i>
                            Reset
                        </a>
                    </div>
                </div>

            </div>
        </div>

    </div>

    <div class="modal fade" id="news-image" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Choose an image</h4>
                    <button class="close" type="button" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">×</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="row" id="news_images"></div>
                </div>
                <div class="modal-footer">
                    <button class="btn btn-secondary" type="button" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

</form>

<script>
    setTimeout(function(){$( "#news_images" ).load( "/news/images", function(){
        $('.newsimage').on('click', function(){
            $('.newsimagefinal').attr('src', $(this).attr('src'));
            $('#select_image_input').val($(this).attr('src'));
        });
    } ); }, 1000);
</script>