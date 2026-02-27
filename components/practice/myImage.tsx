import { Image, Pressable, Text, View } from 'react-native';
import MyImg from '../../assets/images/icon.png';

export default function Content () {
  return <View  style={{backgroundColor: 'plum', flex: 1}}>
    <Text style={{backgroundColor: 'orange', width: 200, height: 100}}>
      Hello World
    </Text>
    <Image source={MyImg} style={{width: 200, height: 200}}/>
    <Image source={{uri: 'https://picsum.photos/200', width:200, height: 200}} />
    <Pressable 
      onPress={() => console.log('block Press')}
      onPressIn={() => console.log('block PressIn')}
      onPressOut={() => console.log('block PressOut')}
      onLongPress={() => console.log('block LongPress')}
    >
      <Text>Press button</Text>
    </Pressable>
  </View>
}