Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847369;
	b=VUun0p8z4wD9udYknY7/hLtnsu+HZzXf9z4bkoWPRwyqh3PYYanXHDcydIZhVmSXYoVd
	 tTT8dazgJUWUsi7I84rF8lDTaIbT8Xld0qoYwLmRU8FkK/uTKNUYaJYnMJHGdsRJ2D5++
	 UrMFxHTTbKS/vX+cCe3zr9CDYgfp4dEPPgTTqM3VfXyRx+qM5aWhDsZAcf2X3X9e0KqDG
	 OehIbmBknuqiaFZ05m6G9srlPscKf3cvfE/A1E5rIzODPglPWb26K+/O/w1nSs1Ae6xTz
	 ORE9aZUrp7Z0DIZhYWdIw+11/7xkf8SK/pTzvJ1ESBd1QGPX3ACvx3NxCs9ERlFk2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WGSoL28+EGHnisJb732N/9Xp9X4cR11csoLnuFLzobY=;
	b=M6e/qeTYOJS0rJxXwkQ7RFI/gs4y2/PG5vLVFOv2GxMpXSWvHx7odxT1qTmTIhTr/VyY
	 D3yqINRrNKninL6IuN7sD2xxaPoNOf9r6KXglaSM2Jr2qbIkjddhqGRf19mlatG09oXHJ
	 hbpo69g09lxTeMr5aR3bDQqc1edH1NdBLXuOwaiSiMgiQTwTM1CFdsp3byErNkSJ8rWYp
	 +dmrF/YztMueUigeb4sowA48yZbNrAC4J0QSvK2SwuOdn0/FcXfhXG+Wj1IwJKsXVKmP7
	 z6v1bvtXiJPDrrfhSMbJRtNgptUDrp/SxVBQFxg33q69m7FEGuNqBEdGgtvm3dA+mQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IGlu1mGr;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93954606A31A;
	Wed,  9 Dec 2026 20:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93954606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=IGlu1mGr
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUQGZ3495169;
	Wed, 9 Dec 2026 20:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=WGSoL2
	8+EGHnisJb732N/9Xp9X4cR11csoLnuFLzobY=; b=IGlu1mGr35bwHp8A7zcROz
	DQmtwz2Wc9Aiu/I1O3ecktlC/xfRmpcAButCMaDrfFQjavdIJ1RJI4tbgRAO5rIy
	fqzHM5w3dZYgktoQl3B3u8WqQ3PPYxz0w4S09W9l48nyWFyPe66rRHJlDnYgTyOW
	5zCamzQhEfCP7Qpim0Vbr23wbmA/rUvwoVWIAm3OI3jXgO55AhqEMoWdHd7jemFl
	/pYytFSurVrYkzAidiFopOr2GwJkYsoxa2ULzSxL2euVeRPm+0uyOR6bXyFIEdF2
	5hWtMSXM8NlsKyHFqIsLtdfQ6maw+CzVZzODn2QkYDqoXsuE2EUqf+NhhXWib5QA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qj4f8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 20:15:59 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GUxeC2892994;
	Wed, 9 Dec 2026 20:15:59 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehgb13-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 20:15:59 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9KFvcQ19530268
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 20:15:57 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6F70F5805B;
	Wed,  9 Dec 2026 20:15:57 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 171AC58067;
	Wed,  9 Dec 2026 20:15:55 +0000 (GMT)
Received: from [9.87.155.194] (unknown [9.87.155.194])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 20:15:54 +0000 (GMT)
Message-ID: <a7a76962-58c5-46c3-a1b4-526a25ef4d13@linux.ibm.com>
Date: Wed, 9 Dec 2026 21:15:53 +0100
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
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <26e18341-ef8f-41b2-b9f7-b15446725880-agordeev@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: IM6DYD74RvCsyRFlCTkLLDzLTSJx_FqI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX7/IGsve0Eaaa
 YuHN1MnuDAsL2qym9RvTqoK9RFiuhyPDTfuU+suHAH/zW+mUR9Hy17jv1YO5wV6MOnFCqWsGOuU
 RyMC0s/M1WCltJd3aaXAWdmalzS7lW4dUsnqB0Wjwv9UHwfnoLZN3gCHCTHy8OdtjW6BJ0fO6ya
 1HMISTHFtYgXjFUDBMA2kz11nWf/kXe2VgGkgAkZNNKPy5JkZkSE8iWbOUEQPw3x2NyE3x/NbzF
 SnF6xTBLLTaKg8hukfXDE76aOHabXCtuvDwngFGxbdYGFBO3/Gug5bISgchJqR4WjdD0jqHhDK0
 30rGpWQ0TvtQshaWH3nZWI4L350/FU7hhRsN/mHGluhzOShbjC+kkXodURkhYeTgAPOo1o2NDCY
 UYgq+SLDElt5WTaLBwyvmFSn+FNpTx4JiAI87ohB0a2M5K5Lkk3KY1hXjiM6mKRAxgUqPRORjwv
 S+4kzvsGZdWz0Ff+dVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NSBTYWx0ZWRfX3OLYJHpPkl7x
 ZhXMbwK4sy78a6UcfZ58y1ep1B7U+nPZXi52D0YNk30b0Snh4Kew+friBERHgg7LFBlB5F5PSSq
 8UpLt85fFO8J9NmfTGCxo/QUIdqUzNE=
X-Proofpoint-GUID: IM6DYD74RvCsyRFlCTkLLDzLTSJx_FqI
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b19b6ff cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=rGD1S6u3jS4QYbRpy1gA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090075


Am 09.12.26 um 21:06 schrieb Alexander Gordeev:
> On Wed, Dec 09, 2026 at 02:42:02PM +0100, Christian Borntraeger wrote:
>> I forgot the cover letter
>>
>>
>> Fix cpumf_sf corner case
>>
>> This was detected when doing the arm on s390 support. There is a corner
>> case with hardware sampling and virtualization exit. This can result in
>> a wrong sample (normal kernel config) or a kernel crash (debug kernel
>> with prefix mapped at an address != 0).
>>
>> Heiko, Alexander, Vasily,
>>
>> There is a small conflict with
>> https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git/commit/?h=next&id=467dd748916e3ea16dd7a465c6330004cf27e55d
>> s390/perf: Recognize SAE guests
>>
>> so we either run this via the kvms390 tree, wait after the merge window
>> or communicate the fixup.
> 
> Is this the conflict resolution you see?
> 
> --- arch/s390/kernel/perf_event-conflict.c	2026-12-09 21:02:00.035910414 +0100
> +++ arch/s390/kernel/perf_event.c	2026-12-09 21:02:27.945383070 +0100
> @@ -63,11 +63,8 @@
>   
>   static enum guest_type is_in_guest(struct pt_regs *regs)
>   {
> -<<<<<<< HEAD
> -=======
>   	if (user_mode(regs) || is_cpum_sf_sample(regs))
>   		return false;
> ->>>>>>> kvm
>   #if IS_ENABLED(CONFIG_KVM)
>   	if (user_mode(regs)) <-----
No, its basically moving the 2nd condition to this line.


>   		return GUEST_TYPE_NONE;
> 
> Thanks!

