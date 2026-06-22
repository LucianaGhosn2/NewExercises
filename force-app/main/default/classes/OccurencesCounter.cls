public class OccurencesCounter {

   public static Map<String, Integer> OccurencesCounter (List<String> ListValues) {
   
        Map<String, Integer> MapOccurences = new Map<String, Integer>();
        
        for (String v: ListValues) {
            
     
            if (MapOccurences.containsKey(v)) {
                Integer currentCount = MapOccurences.get(v);
                MapOccurences.put(v, currentCount + 1);
            } else {
                MapOccurences.put(v, 1);
            }
        }
        
        return MapOccurences;
    }
}