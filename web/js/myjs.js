
function dolike(pid,uid)
{
    console.log(pid+" , "+uid)
    const d={
        uid: uid,
        pid: pid,
        operation:'like'
    }
    $.ajax({
        url: "likeservlet",
        data:d,
        success: function (data, textstatus,jqXHR)
        {
             console.log(data)
             if(data.trim()=='true')
             {
                 let c=$(".like-counter").html();
                 c++;
                 $('.like-counter').html(c);
             }
        },
        error: function (jqXHR, textstatus, erroeThrown)
        {
            console.log(data)
        }
    })
        
}

