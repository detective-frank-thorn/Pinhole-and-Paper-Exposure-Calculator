<?php
/**
 * Paper Exposure Lab Embed
 * Listens for messages from the Paper Exposure Lab iframe (?embed=1):
 *   pel-height  -> sizes the iframe to fit, so there's no inner scrollbar
 *   pel-top     -> scrolls the iframe into view when switching Expose / Develop
 * Only iframes with class "pel-embed" are touched.
 */
class pluginPaperExposureLabEmbed extends Plugin {

    public function siteHead()
    {
        echo '<style>iframe.pel-embed{display:block;width:100%;border:0;min-height:700px;background:#090c11;border-radius:8px}</style>' . PHP_EOL;
    }

    public function siteBodyEnd()
    {
        echo <<<'HTML'
<script>
(function () {
  window.addEventListener('message', function (e) {
    var d = e.data;
    if (!d || (d.type !== 'pel-height' && d.type !== 'pel-top')) return;
    var frames = document.querySelectorAll('iframe.pel-embed');
    for (var i = 0; i < frames.length; i++) {
      if (frames[i].contentWindow !== e.source) continue;
      if (d.type === 'pel-height' && typeof d.height === 'number') {
        frames[i].style.height = Math.ceil(d.height) + 'px';
      } else if (d.type === 'pel-top') {
        var top = frames[i].getBoundingClientRect().top;
        if (top < 0) frames[i].scrollIntoView({ behavior: 'smooth', block: 'start' });
      }
    }
  });
})();
</script>
HTML;
    }
}
