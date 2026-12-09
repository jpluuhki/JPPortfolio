class musicData {
  int songNumber;
  String songName;
  String artistName;
  String genre;
  String time;
  int BPM;
  int releaseYear;
  String features;
  
  
  musicData(int num, String sn, String an, String g, String t, int bpm, int ry, String f) {
    songNumber = num;
    songName = sn;
    artistName = an;
    genre = g;
    time = t;
    BPM = bpm;
    releaseYear = ry;
    features = f;
}
}
