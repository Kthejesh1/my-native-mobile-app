import { useEffect, useState } from "react";
import {
  Alert,
  Platform,
  ScrollView,
  StyleSheet,
  Switch,
  Text,
  useWindowDimensions
} from "react-native";
import { SafeAreaView } from "react-native-safe-area-context";

export default function Content() {
  const [showModal, setShowModal] = useState(false);
  const [name, setName] = useState("");
  const handleAlert = () => {
    Alert.alert("Error", "Something went wrong");
  };

  // let { width, height } = Dimensions.get('screen');
  let { width, height } = useWindowDimensions();

  useEffect(() => {
    fetch('https://jsonplaceholder.typicode.com/todos').then(async (data) => console.log('data is', await data?.json()))
  }, [])
  

  console.log("Platform  ", { OS: Platform?.OS, Platform });
  return (
    <SafeAreaView style={styles.mainCntr} >
      <ScrollView contentContainerStyle={styles.scroll}>
        {/* <View>
      <Text>
       Hiel
      </Text>
    </View>*/}
        {/* {Array(30)
          .fill(0)
          .map((el, ind) => (
            <Text key={ind}>Hello </Text>
          ))} */}
        {/* <FlatList
  data={Array(1000).fill(0)}
  renderItem={({ index }) => <Text>Item {index}</Text>}
  initialNumToRender={10}
/> */}

        {/* <Button title="Press me" onPress={(e) => console.log('Pressed', e)} /> */}
        {/* <Pressable onPress={() => setShowModal(true)}>
      <Text >Hello</Text>
    </Pressable>
    <Modal visible={showModal} onRequestClose={() => setShowModal(false)}>
      This is a modal
    </Modal> */}

        {/* <StatusBar barStyle="dark-content"  animated backgroundColor="yellow"/> */}
        {/* <ActivityIndicator color='#000'  size={'large'}/> */}
        {/* <Text onPress={handleAlert}  style={styles.text}>Show Alertd</Text> */}

        {/* <KeyboardAvoidingView behavior="height" style={{ flex: 1 }}>
          <TextInput
            placeholder="Enter name"
            onChangeText={(e) => setName(e)}
            style={styles.input}
          />
        </KeyboardAvoidingView> */}

        <Switch value={showModal} onValueChange={() => setShowModal(!showModal)}/>

        <Text>{name}</Text>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  mainCntr: {
    display: "flex",
    flex: 1,
    backgroundColor: "#fff",
    color: "#000",
    alignItems: "center",
    gap: 50,
  },
  scroll: {
    flex: 1,
    height: "auto",
  },
  text: {
    padding: 15,
    paddingHorizontal: 30,
    paddingBottom: 40,
    borderColor: "#000",
    borderWidth: 1,
    // borderRadius: '50%'
  },
  input: {},
});
