package anifire.core
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.getDefinitionByName;
   
   public class GoBase extends Sprite
   {
      
      public function GoBase()
      {
         super();
         this.addEventListener(Event.FRAME_CONSTRUCTED,this.doInitSkin);
      }
      
      private function doInitSkin(e:Event) : void
      {
         this.removeEventListener(Event.FRAME_CONSTRUCTED,this.doInitSkin);
         var clazz:Class = getDefinitionByName("anifire.core.GoBaseWorkerImp") as Class;
         var worker:GoBaseWorker = new clazz();
         var fn:Function = worker["initSkin"];
         fn(this);
      }
   }
}

