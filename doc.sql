React Native:

1. View
-- View is like div in HTML
-- If content overflows, it will be hidden by default. 

2. ScrollView
-- ScrollView is like div in HTML. It allows the content to be scrollable.
-- Ex: <ScrollView style={styles.mainCntr} contentContainerStyle={styles.mainCntr}> ... </ScrollView>

2. Text
-- Text is like p in HTML. Every text should be inside a Text component.

3. Image
-- Image is like img in HTML
-- example: <Image source={require('@/assets/images/icon.png')} style={{width: 200, height: 200}}/>

4. Button:
-- Button is like button in HTML
-- example: <Button title="Click me" onPress={() => alert('Button pressed')}/>

5. Pressable:
-- To add any event handler to a component, we wrap with Pressable.
-- example: <Pressable onPress={() => alert('Button pressed')}><Text>Click me</Text></Pressable>

6. Modal:
-- Modal is like modal in HTML
-- example: <Modal visible={true} onRequestClose={() => alert('Modal closed')}><Text>Modal</Text></Modal>

8.  StatusBar:
-- StatusBar is the top bar of the app.
-- example: <StatusBar barStyle="dark-content" />

9. ActivityIndicator:
-- ActivityIndicator is like loading spinner in HTML
-- example: <ActivityIndicator size="large" color="blue" animating={true} />

10. Alert:
-- Alert is like alert in HTML
-- example: Alert.alert('Alert', 'Alert message', [{text: 'OK', onPress: () => alert('OK pressed')}, {text: 'Cancel', onPress: () => alert('Cancel pressed')}]);

11. StyleSheet:
-- StyleSheet is like CSS in HTML
-- 1. Inline style: <View style={{backgroundColor: 'red', width: 200, height: 100}} />
-- 2. StyleSheet: const styles = StyleSheet.create({
--   container: {
--     backgroundColor: 'red',
--     width: 200,
--     height: 100,
--   },
-- });
-- <View style={styles.container} /> or <Text style={[styles.title, styles.container]} />

12.BoxModel:
-- border (web) => border-width, border-color, border-style in React Native
-- paddingVertical and paddingHorizontal are the same as padding in web
-- borderRadius, boxShadow don't work as expected in React Native, and we have to specify each subproperty.
-- Also both doesn't work for IOS and Android. need to use different properties for each platform like androidShadow: {elevation: 10, borderRadius: 10, etc.}.
-- Styles inheritance in react native is limited. ex: color of parent View is not applied to child Text elements.

13. Flexbox:
-- By default flex is column wise in React Native unlike web.
-- By default View is display: flex in react native.

14. Dynamic UI(Dimension API):
-- We can use Dimension API to get the dimensions of the screen.
-- example: const { width, height } = Dimensions.get('window'); or "screen"
-- way2: useWindowDimensions hook
-- example: const { width, height } = useWindowDimensions();

15. SafeAreaView:
-- SafeAreaView is a component that ensures that the content is not covered by the status bar or navigation bar in IOS, Android etc.
-- example: <SafeAreaView style={{flex: 1}}><Text>SafeAreaView</Text></SafeAreaView>

16. Platform:
-- Platform is a module that provides information about the platform of the device.
-- example: Platform.OS, Platform.Version, Platform.select({ios: 'ios', android: 'android', web: 'web'});
-- way2: we can name component file with .android.tsx, .ios.tsx, .web.tsx etc. and it will be used based on the platform.

17. FlatList:
-- FlatList is a component that renders a list of items lazily when they are needed in UI screen.
-- example: <FlatList data={[{id: 1, name: 'Item 1'}, {id: 2, name: 'Item 2'}, {id: 3, name: 'Item 3'}]} renderItem={({item}) => <Text>{item.name}</Text>} />

18. SectionList:
-- SectionList is a component that renders a list of items with sections.
-- example: <SectionList data={[{title: 'Section 1', data: [{id: 1, name: 'Item 1'}, {id: 2, name: 'Item 2'}, {id: 3, name: 'Item 3'}]}, {title: 'Section 2', data: [{id: 4, name: 'Item 4'}, {id: 5, name: 'Item 5'}, {id: 6, name: 'Item 6'}]}]} renderItem={({item}) => <Text>{item.name}</Text>} renderSectionHeader={({section: {title}}) => <Text>{title}</Text>} />

19. Forms (TextInput, Switch, Slider, Picker, etc.):
-- TextInput is like input in HTML
-- example: <TextInput placeholder="Enter your name" onChangeText={(text) => setName(text)} />

20. KeyboardAvoidingView:
-- KeyboardAvoidingView is a component that ensures that the content is not covered by the keyboard in IOS, Android etc.
-- example: <KeyboardAvoidingView style={{flex: 1}}><Text>KeyboardAvoidingView</Text></KeyboardAvoidingView>

21. Switch:
-- Switch is like switch in HTML
-- example: <Switch value={isEnabled} onValueChange={setIsEnabled} />

22. Network Request:
-- Network Request is like fetch in HTML
-- example: fetch('https://api.example.com/data')
  .then(response => response.json())
  .then(data => console.log(data))
  .catch(error => console.error('Error:', error));

23. Navigation:
-- Navigation is like router in HTML
-- example: <Link href="/about">About</Link>

24. Stack Navigator:
-- Stack Navigator is like stack in HTML
-- example: <Stack.Navigator>
  <Stack.Screen name="Home" component={HomeScreen} />
  <Stack.Screen name="Settings" component={SettingsScreen} />
</Stack.Navigator>

25. Tab Navigator:
-- Tab Navigator is like tab in HTML
-- example: <Tab.Navigator>
  <Tab.Screen name="Home" component={HomeScreen} />
  <Tab.Screen name="Settings" component={SettingsScreen} />
</Tab.Navigator>

26. Drawer Navigator:
-- Drawer Navigator is like sidebar in HTML
-- example: <Drawer.Navigator>
  <Drawer.Screen name="Home" component={HomeScreen} />
  <Drawer.Screen name="Settings" component={SettingsScreen} />
</Drawer.Navigator>

27. Bottom Tab Navigator:
-- Bottom Tab Navigator is like bottom tab in HTML
-- example: <BottomTab.Navigator>
  <BottomTab.Screen name="Home" component={HomeScreen} />
  <BottomTab.Screen name="Settings" component={SettingsScreen} />