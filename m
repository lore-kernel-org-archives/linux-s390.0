Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965528;
	b=Gdcs7r3pwNn/M8xsQ3onPFntrtrOWscHsPuJpLK9NX6+mnYls91XB+laD+3lv95bHtUn
	 iDdMSunzgqSTAPCVgS5RZKQ0ZQrcONHqVeWoX6O++KBySvpvw9lrCklxh75Xt3nnQM7Fj
	 iG9RjrwnHLQsfiSvQOJ4clrXKTDgNQeeGL8c5OJnHLYTBPu7QlElNIk2N5kq6WEIs3Xwb
	 r6CY7bxfEYpIE5o8FvrB8oQHOW6NxNldq05ETw0I2hECru1ChEJFrUYVsxgkxX1Go7hd0
	 YEDx7hpdnk3VVTG2k6Xv9KB5H6xwsRQZUzz7CslufJQkAdRL3eFCdHCETbKtZZoZsgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965528;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YzklOpwg0fhFO4h+WfTaVTzntxR5BLVjsPBWNVIcvuc=;
	b=E5kCGFyasC+cfHuoIZ7NzmjPy4XXjH+xljb5dXWCuhlFH9yGcniW4IGP6sZSxJj3EBYh
	 vi6ee4OUook4RELSYazA4GTEXrxHrMslNyy4X0u4PBRWX/RUtikTewmuM8kxMk6cKmqes
	 NAC4ur8sPK8TZXBCkEjxPtG+SVRejF90e9HAgfnt9ggzvXwx2tsdIX2JCM/5n/CYpiXDk
	 UrGBz9Hp0vCanakvk5JdgMhWheHcUjaa4TPyGU1T8CA8zivROgGVoeDI6ym77IeTeteNS
	 RqYT19RH/GQWC2yUpbjje+bHza1j3ucsHh+egM4Jp5SDfNbFTsJNC6DrnVcUJrhkQEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c3dmRtni;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AB0606A31A;
	Tue, 22 Dec 2026 18:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=c3dmRtni
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMIUFI61266146;
	Tue, 22 Dec 2026 18:52:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=YzklOp
	wg0fhFO4h+WfTaVTzntxR5BLVjsPBWNVIcvuc=; b=c3dmRtniODeXPOxxs3aiDm
	aVP86R7WTZMjPLVcXn9SsNu1cbfqjD+MUmv0JmkGBSkYbrLVfExJrUfZE8mlM9E3
	OgsYWYW1tmJPDrpnovKbeACRGsFGPMLWA9yy1sNTHfOCeAxVqGk4bcp6G8gQfXSx
	Kj5CozYY/WZfe4HTZGJgKPgQKOr428A5ZIkLUtynZtwA9h3wybW5CJgI34iIOKJu
	kedubzMJzRtYK3XhHsaO807UQ4w9LvqfkVN08gVTyh6obY4HzvyuXQL8CqxAsL9S
	C8QWuxZYkeSC8nTM2uHAD/wIomoSAf3k1ai6JBAWgPjOA+qkFLq2KeJxQbEzRxmw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2ueveyp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 18:52:06 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMIYJUm2656409;
	Tue, 22 Dec 2026 18:52:06 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19h7p7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 18:52:06 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMIq4v319595818
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 18:52:04 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7EF3158061;
	Tue, 22 Dec 2026 18:52:04 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7F22158053;
	Tue, 22 Dec 2026 18:52:03 +0000 (GMT)
Received: from [9.61.249.75] (unknown [9.61.249.75])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 18:52:03 +0000 (GMT)
Message-ID: <212e37cd-7156-4915-aa18-ee8a73517035@linux.ibm.com>
Date: Tue, 22 Dec 2026 10:52:00 -0800
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/4] s390/pci: Set PCI device state to normal on hot
 reset
To: Niklas Schnelle <schnelle@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, gbayer@linux.ibm.com, bblock@linux.ibm.com,
        stable@vger.kernel.org
References: <20261221175948.925-1-alifm@linux.ibm.com>
 <20261221175948.925-3-alifm@linux.ibm.com>
 <8134c4dd8e393298b80e8b1a198a8b7bb05d8585.camel@linux.ibm.com>
Content-Language: en-US
From: Farhan Ali <alifm@linux.ibm.com>
In-Reply-To: <8134c4dd8e393298b80e8b1a198a8b7bb05d8585.camel@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NyBTYWx0ZWRfX58PeggKSZIB5
 6HCvhs/kPMY8Cpss6bcCWb2GEPU1T3M+zChxUnzWTrJaLM23maUZRsCVHP4Zmowbd1u9jN1m0FO
 /HTnwezDVVR9C0GFBp2RtIoWImh0+osfNKYhcnt/bMz3zgo/ZpmkOVUHmGVx4Jt/iwG8Os7RXsQ
 qFZcsXsfLkH+zFH9vhiq6ZO8MTfb1OSVB+n8tLSN+H420fns/pUewfnMEixpVPecylszUePToFA
 omMUTZ4wmT+wlqyk/d/01jIHv4Keb3KOpbbpeoS8sBovuu3stj6FOc0B5LtMK3YNcEpCxs9b2To
 tgrIe/8dmu9luS04pzXhLp3aAUe2YTmDHjW/TMWiJn7IgAoUygeWqOgcvF6x0q2N2zvVTVj8aJi
 Xn1duAQ8GozSHKrpulOLHV2+A4Cl+4zlSluWzGRlLcx0KU2GbyzYt/8ag/8COeDgclhpmDCxg3t
 Wo2bdPYJuFh1vNHu1Yg==
X-Proofpoint-ORIG-GUID: G_pPBZSsRJv5hRr2bj-FJ6xQgMaG9ufH
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2ac6d6 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=0HCL_7IzH8kdHun_USYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NyBTYWx0ZWRfX+8lRZexdeoDv
 5ckMfW/eyWo9UnlddjidObPKiMCBMgvT1F5RFi2MA07c+ABHInBgW28wc/OQb+oE7M5Bn4cdPhF
 j7Az4YinLjr9QYWXZpprPBRlGgCYaw0=
X-Proofpoint-GUID: G_pPBZSsRJv5hRr2bj-FJ6xQgMaG9ufH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220057


On 12/22/2026 2:52 AM, Niklas Schnelle wrote:
> On Mon, 2026-12-21 at 09:59 -0800, Farhan Ali wrote:
>> After a successful hot reset the zPCI function is back in a normal
>> state, but the pdev's error_state was only reset by some callers.
>> Do it in zpci_hot_reset_device() so every caller gets the same result,
>> and drop the now redundant assignment in zpci_event_do_reset().
>>
>> Fixes: 9f240376d034 ("s390/pci: Store PCI error information for passthrough devices")
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
>> Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
>> ---
>>   arch/s390/pci/pci.c       | 7 +++++++
>>   arch/s390/pci/pci_event.c | 1 -
>>   2 files changed, 7 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
>> index eef10dd1beed..283eac13740b 100644
>> --- a/arch/s390/pci/pci.c
>> +++ b/arch/s390/pci/pci.c
>> @@ -785,6 +785,7 @@ EXPORT_SYMBOL_GPL(zpci_disable_device);
>>    */
>>   int zpci_hot_reset_device(struct zpci_dev *zdev)
>>   {
>> +	struct pci_dev *pdev;
>>   	int rc;
>>   
>>   	lockdep_assert_held(&zdev->state_lock);
>> @@ -804,6 +805,12 @@ int zpci_hot_reset_device(struct zpci_dev *zdev)
>>   	}
>>   
>>   	rc = zpci_reenable_device(zdev);
>> +	if (!rc) {
>> +		pdev = pci_get_slot(zdev->zbus->bus, zdev->devfn);
>> +		if (pdev)
>> +			pdev->error_state = pci_channel_io_normal;
>> +		pci_dev_put(pdev);
>> +	}
> Sashiko says:
> "Unlike zpci_event_do_reset(), zpci_hot_reset_device() is also called
> from reset_slot() via pci_reset_function() or vfio_pci_ioctl_reset()
> without checking pdev->error_state.  In pci_dev_set_io_state(),
> permanent failure is terminal and only pci_channel_io_frozen may return
> to normal.
> On a permanently failed device, pci_dev_save_and_disable() skips
> pci_save_state() while pci_dev_is_disconnected() is true.  Clearing
> error_state here causes pci_restore_state() to write unsaved config
> space to the device and revives it for future error recovery.
> Using cmpxchg(&pdev->error_state, pci_channel_io_frozen,
> pci_channel_io_normal) would preserve pci_channel_io_perm_failure."
>
> I think it's correct in that we should not allow this to get us out of
> pci_channel_io_perm_failure, but I think the better solution vs the
> cmpxchg() would be to not attempt the reset / zpci_reenable_device() if
> pci_dev_is_disconnected() is true. This probably deserves an info
> message too.

Yeah I think Sashiko does have a valid point here. This makes me think 
again that this should probably moved to reset_slot() and maybe just 
call pci_dev_set_io_state() to pci_channel_io_nomal on a successful hot 
reset. It will keep the zpci_hot_reset_device() to only do a zPCI CLP 
disable/enable rather than worry about the PCI device error_state.

Thanks

Farhan


>>   
>>   	return rc;
>>   }
>> diff --git a/arch/s390/pci/pci_event.c b/arch/s390/pci/pci_event.c
>> index d6af4015223e..44c4daa71fbb 100644
>> --- a/arch/s390/pci/pci_event.c
>> +++ b/arch/s390/pci/pci_event.c
>> @@ -185,7 +185,6 @@ static pci_ers_result_t zpci_event_do_reset(struct pci_dev *pdev,
>>   		pr_err("%s: The reset request failed\n", pci_name(pdev));
>>   		return ers_res;
>>   	}
>> -	pdev->error_state = pci_channel_io_normal;
>>   
>>   	if (driver->err_handler->slot_reset)
>>   		ers_res = driver->err_handler->slot_reset(pdev);
