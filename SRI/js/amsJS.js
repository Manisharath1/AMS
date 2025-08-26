function DisplayToolTip() {
    document.getElementById('divToolTip').style.left = window.event.x + 10;
    document.getElementById('divToolTip').style.top = window.event.y + 10;

    document.getElementById('divToolTip').style.visibility = 'visible';
}

function HideToolTip() {
   
        document.getElementById('divToolTip').style.visibility = 'hidden';
   
}

showMenu = function() {
    var div = document.getElementById('box1');
    div.style.display = 'block';
}
hideMenu = function() {
    var div = document.getElementById('box1');
    div.style.display = 'none';
}