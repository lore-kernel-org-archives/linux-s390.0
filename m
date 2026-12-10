Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892192;
	b=4mZEhbvECeNM8i1kTHQ9sWUgOw2gU49Yvvsjl1kX2RPtn6OtBEKF3J/9r7HiQ6YdEs6X
	 LX3amHgCg7MT5hrPrqymQT/nSSrcLjSyV0o9UumEOW9s6kCsWxeieydIb1YHm8S99Gz5d
	 3nAXZnm9uVdHoDPnDVTCnAx2HrVWpBJtk8xtEXgX9qcTGQm5EK0YrNFQaJtIo3rD86P5z
	 0QFKslfIZAnin3sK5wwEiB21cQHE0DwW5FsKM3pxgD8yLHMHdjVEaMp9p0pgRIF8CCQQc
	 t1dZyfL22sm78AQpw5kHpRudg8c5tAvLhmaiZmrilXwHUT6Ig/mHN0y6qs9pD6HBtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BalbU0TyPZQtLk/S3zkckeYMHbT6ODWl+S7DiI/vE30=;
	b=dZz0iQMCbvCUYUQe1Y3FeAoEFTBsOZgvVKvx3WCGYLLNUymt6kpu0fJEtklQzzybZrF8
	 4Ukqs0qauAER+u1zC5ku+GSqKluLWCCg2fpPV35QHBh3gdUASzA2e51Q8blGsN7XF0+g1
	 vVWihX4lbGXd3itu3uBPrZ6aUNVuRrJ3532r6wfZ2LIou7VXAxrcpFDYIYfxCbZ1W676y
	 KQesve8uydjMGfHfGYuY3AoYp5FJxJb3ltxUsLMPoEHQ2IMBt3v01qTH17sF4UErrGA+X
	 Ipcq6sYs2mGWfxIKBv2+N5wt5+N4ChASuY/hsEJD1DS5y1fGBqI8AvCmhR8IMGD7BVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=o27yGagl;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0225606A31A;
	Thu, 10 Dec 2026 08:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0225606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=o27yGagl
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9KRkid2220201;
	Thu, 10 Dec 2026 08:43:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=BalbU0
	TyPZQtLk/S3zkckeYMHbT6ODWl+S7DiI/vE30=; b=o27yGaglwRxM/KAGTF0lHl
	vasrqUv2CF7AggLIKh42LYCnauFj4284tGqTdPnQS6Kjp3CbJBxMtUIOHFAD9Gl+
	WbR1LbCULn9DZ+WKWcmME1poVf+VYPMbFw35ffJ30DyhCvctA5occzQ8m/Gr9V6v
	kchepwg5bGzJVby3dPzOBJquWqrIDlp2ob4bvXoh9YAj8QwF18naw2DKPosz6h+h
	SnVOe3jIjwleG0W8/G+5yxsXReVpxKj54e6j1/dJvuxFo9de1i9C5WUsXCUJj9n9
	q/I0o0Q4qn2l+cLw7X8Kl90c24UIMtm/rbnqevPTuQ6D7dg27AWamG+pCcuHgzgA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7w609-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:43:06 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6xJsX1674487;
	Thu, 10 Dec 2026 08:43:06 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jeftjrmh7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:43:06 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA8h44l18219600
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 08:43:04 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 47F7258061;
	Thu, 10 Dec 2026 08:43:04 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 533C558059;
	Thu, 10 Dec 2026 08:43:02 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 08:43:02 +0000 (GMT)
Message-ID: <a99b3ee0-db64-440e-9d61-781489029767@linux.ibm.com>
Date: Thu, 10 Dec 2026 09:43:01 +0100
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
Subject: Re: [PATCH v2 1/1] s390/perf: Do not dereference cpum_sf sample
 register
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Heiko Carstens
 <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        KVM <kvm@vger.kernel.org>, linux-s390 <linux-s390@vger.kernel.org>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>
References: <20261209134053.231684-1-borntraeger@linux.ibm.com>
 <002c5063-4882-4c79-b201-fa7c456f14b6@linux.ibm.com>
 <26e18341-ef8f-41b2-b9f7-b15446725880-agordeev@linux.ibm.com>
 <a7a76962-58c5-46c3-a1b4-526a25ef4d13@linux.ibm.com>
 <161fdfaf-ef67-4179-a4ac-8567cd44d99c-agordeev@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <161fdfaf-ef67-4179-a4ac-8567cd44d99c-agordeev@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX+U10GO5AFxgo
 SKegtCtZbhENBtsVXLf2crIcBA/4AgAgbDVdQqH4q/n35SLx9UE7cj7ziMMRVeRSmk8MS+js3vE
 VSXZEj2pKputLTUPqeVDlBECFCRtQEnEnIH91l4lKMM0wltNnzxr98GG6+p6TqZnwBkQ+GXo7h8
 a5j3dDyujRUqa9LA1Rp1hl+A1BY1RSI55W3ck6UQGX31grW9/srDZjH/gBBOmr0SkifuhqY9YKJ
 VU6RzvUf0Fl9tjhXJyCHu/jDUAyYLGQ/2LSomOObHhLJ833HCCVKWYQLQrSOXYpu8tvkjAcnRZv
 2bocrFZIIps8khJQ3MqvpHjW8pS0PIh0ZZrOSWIG4oacyG4alecE/17JU1HC4yajvJYtTCrO0Mc
 hQF2wVSMvnkqG8VrsE2MVVlQ3IYPP6sURDi0TaoT4cH/pFGrwduPEDPkTxHwwEjl2PC/dLUPH6o
 tF75R2VBvAJSwiz8ydA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX15bW6dT5yz53
 /7HxEB7ohMwBwtDIn8XLxpt8rF1EMnjGkgrvMD0gkTTS366UFlegSIHlRTBA0uvFXmEVvjkk63t
 khriB2fTsNhz0XST+bhGa2ebmPtSg14=
X-Proofpoint-GUID: aNWiflSU_skuuI2PlIAK6hznLOuO43SC
X-Proofpoint-ORIG-GUID: aNWiflSU_skuuI2PlIAK6hznLOuO43SC
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b1a661a cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=d0V6rIAcs7tbNHLX-2oA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033



Am 10.12.26 um 09:35 schrieb Alexander Gordeev:
> On Wed, Dec 09, 2026 at 09:15:53PM +0100, Christian Borntraeger wrote:
>>
>> Am 09.12.26 um 21:06 schrieb Alexander Gordeev:
>>> On Wed, Dec 09, 2026 at 02:42:02PM +0100, Christian Borntraeger wrote:
>>>> I forgot the cover letter
>>>>
>>>>
>>>> Fix cpumf_sf corner case
>>>>
>>>> This was detected when doing the arm on s390 support. There is a corner
>>>> case with hardware sampling and virtualization exit. This can result in
>>>> a wrong sample (normal kernel config) or a kernel crash (debug kernel
>>>> with prefix mapped at an address != 0).
>>>>
>>>> Heiko, Alexander, Vasily,
>>>>
>>>> There is a small conflict with
>>>> https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git/commit/?h=next&id=467dd748916e3ea16dd7a465c6330004cf27e55d
>>>> s390/perf: Recognize SAE guests
>>>>
>>>> so we either run this via the kvms390 tree, wait after the merge window
>>>> or communicate the fixup.
>>>
>>> Is this the conflict resolution you see?
>>>
>>> --- arch/s390/kernel/perf_event-conflict.c	2026-12-09 21:02:00.035910414 +0100
>>> +++ arch/s390/kernel/perf_event.c	2026-12-09 21:02:27.945383070 +0100
>>> @@ -63,11 +63,8 @@
>>>    static enum guest_type is_in_guest(struct pt_regs *regs)
>>>    {
>>> -<<<<<<< HEAD
>>> -=======
>>>    	if (user_mode(regs) || is_cpum_sf_sample(regs))
>>>    		return false;
>>> ->>>>>>> kvm
>>>    #if IS_ENABLED(CONFIG_KVM)
>>>    	if (user_mode(regs)) <-----
>> No, its basically moving the 2nd condition to this line.
> 
> Ah, of course ;)
> 
> I would prefer not to spray the perf_event.c changes and
> route it via the kvms390 tree then.
Sure, will do.
