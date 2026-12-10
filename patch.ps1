Copy-Item index.html index.backup.html
$f=(Resolve-Path index.html).Path
$global:s=[IO.File]::ReadAllText($f)
function Rep($a,$b){if(-not $global:s.Contains($a)){throw "Not found: $a"};$global:s=$global:s.Replace($a,$b)}

$css=@'
.disc{position:absolute;inset:0;z-index:80;display:flex;align-items:center;justify-content:center;background:rgba(0,0,0,.9);opacity:0;visibility:hidden;transition:opacity .2s,visibility 0s .2s}
.disc.on{opacity:1;visibility:visible;transition:opacity .15s}
.disc canvas{width:min(38vmin,320px);height:min(38vmin,320px);filter:blur(2px) brightness(.85)}
.disc.on canvas{animation:cdstep 4s steps(14) infinite}
@keyframes cdstep{to{transform:rotate(360deg)}}
'@

$html=@'
<div class="disc" id="disc" aria-hidden="true"><canvas id="disc-cv" width="48" height="48"></canvas></div>
  <div class="hints">
'@

$js=@'
var discEl=document.getElementById('disc'),discT=0,discW=null,reading=false;
  (function(){var c=document.getElementById('disc-cv').getContext('2d'),r=24;
    var gr=c.createRadialGradient(r,r,0,r,r,r);gr.addColorStop(0,'#dfe3f5');gr.addColorStop(.3,'#b9c0e0');gr.addColorStop(.7,'#8d97c9');gr.addColorStop(1,'#5b6498');
    c.fillStyle=gr;c.beginPath();c.arc(r,r,r-1,0,6.2832);c.fill();
    c.fillStyle='rgba(255,255,255,.5)';c.beginPath();c.moveTo(r,r);c.arc(r,r,r-1,.3,1.1);c.closePath();c.fill();
    c.fillStyle='rgba(160,200,255,.3)';c.beginPath();c.moveTo(r,r);c.arc(r,r,r-1,3.6,3.9);c.closePath();c.fill();
    c.globalCompositeOperation='destination-out';c.beginPath();c.arc(r,r,4,0,6.2832);c.fill()})();
  function readDisc(url){
    if(reading)return;reading=true;
    try{discW=window.open('','_blank');if(discW)discW.opener=null}catch(e){discW=null}
    discEl.classList.remove('on');void discEl.offsetWidth;discEl.classList.add('on');
    discT=setTimeout(function(){discEl.classList.remove('on');reading=false;
      if(discW&&!discW.closed)discW.location.href=url;else window.open(url,'_blank','noopener');discW=null},1800)}
  function stopDisc(close){clearTimeout(discT);discEl.classList.remove('on');reading=false;
    if(close&&discW&&!discW.closed){try{discW.close()}catch(e){}}discW=null}
  function openItem(i){
'@

Rep '<button id="skip" type="button">Skip intro</button>' ''
Rep "document.getElementById('skip').addEventListener('click',end);" ''
Rep '</style>' ($css+"`n</style>")
Rep '<div class="hints">' $html
Rep 'function openItem(i){' $js
Rep 'quiet();var it=list[i];if(!it)return;' 'quiet();if(reading)return;var it=list[i];if(!it)return;'
Rep "if(it.url){sfx('select');window.open(it.url,'_blank','noopener');return}" "if(it.url){sfx('select');if(list===MENUS.projects)readDisc(it.url);else window.open(it.url,'_blank','noopener');return}"
Rep 'quiet();if(!trail.length)return;' "quiet();if(reading){stopDisc(true);sfx('back');return}if(!trail.length)return;"
Rep 'function setSel(i,quiet){' 'function setSel(i,quiet){if(reading)return;'
Rep 'window.onIntroStart=function(){' 'window.onIntroStart=function(){stopDisc(true);'

[IO.File]::WriteAllText($f,$global:s,(New-Object System.Text.UTF8Encoding($false)))