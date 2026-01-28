import axios, {AxiosResponse} from '@ohos/axios'
import { url } from '@kit.ArkTS'

const instance = axios.create({
  baseURL:"http://10.244.102.184:3000"
})

//get请求函数
export const $get = async <T>(url:string)=>{
  let res:AxiosResponse<Array<T>> = await instance.get(url
    // ,{
    // params:{
    //   _start:1,
    //   _end:4
    // }
  // }
  )
  console.log("get result", JSON.stringify(res))
  return res.data
}

