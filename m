Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399216;
	b=FjPt7nuvahOFBqf/PBO84IMWqMynKRfWbKoaP9YmJmEi/8E8E/OjujOknUTolsMcAVrw
	 6EOLNKLEgxCNlUfUhOfO6oHFJnK0/PHSLcSksStCGPHG8Ek4v7Gpzm4AxzRzmvXCM4TAV
	 IIfhWMQ4N1Ag3YJOQDbakto8wvQBhVOvabXG738hxpagaLQc5lmPRyIpxiYmpq8MU0MGO
	 MhFTE5LXh0UItIn2l7eGVVw1WGIA8TkSpy8Jt7g06k6a2X/++DQOjtmpPXoL74rsRbOs3
	 EPy35+NX/sIHlZbZ5WAwmoDNqQtPmNy+QH73A/rXbcxu3ushFcxkKhG4+shlZHufUwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L4gKUuhHxaaxdnxjYjlnEYMUZV7P3mKUfeti5W/z73w=;
	b=RsWp/CUR7J89W9r1xGnsatvtEoJR1yaj5v7ztcPq3f4iudrROLemj2kdkYVPBBHQu4LJ
	 VijbLgzMjFsafByCkqgBU86NonQC5qikJoVV80LKREchcB8NGfAVIiVxwdNa9dRMymPs1
	 v2DyeZji4EiCyQTfFYJYjQoi+hfpI+nfJ18vyZ6ocqjeC5YnSAdfuj3jlOMl0XxenBbNl
	 WHT1ljXjNd8Mg/46I0VN+FuU+wZqp0lU3/LOoo54nlQlf7vn5/DDaN81YDBvfKW1O9MoL
	 E9nJGVjFE0VixVwNBLwJP/lwzKnAFbut228yUnkPnr5PU0A28XccRnfBY/+XJ/9vxOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="MIp/Aar9";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11CC606A32C;
	Fri,  4 Dec 2026 15:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11CC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MIp/Aar9
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYpUu2385447;
	Fri, 4 Dec 2026 15:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=L4gKUu
	hHxaaxdnxjYjlnEYMUZV7P3mKUfeti5W/z73w=; b=MIp/Aar9RgJo2SFe59D6Nb
	zHLPuIRPoxHPIvMV5gY2HuprN7ZMpQs9961HBy5nwhoOa4m+izfd3qbFfRUX2jGG
	aarUOz/f1wOukqKeKXB4EmJEvQRi++uVN1ZpUuI2+pVRKBpFa+alwvlE5CKQGAv9
	CEUMLZk12cbPt/BPFv7M/NqNyDTyVKwLcZhL5KWV48UVKxQaIGVziaccj0C4b1kB
	tnETm0Kg+MWEntiJvnadt7CbaBBSCJqC2EtWHurUxo4hWCXwEsY+vwvoPW2eZhTN
	zrIeml79BpXjexkXwVzEjZSpkjX2qA2t7uk1DRF5mgXsePu0EAWdDwLm+zvhM0gw
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgetmet-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 15:46:53 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYVgT3669981;
	Fri, 4 Dec 2026 15:46:52 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa6q88-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 15:46:52 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4FkpP954657534
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 15:46:51 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 481E55805B;
	Fri,  4 Dec 2026 15:46:51 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 875E158058;
	Fri,  4 Dec 2026 15:46:49 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 15:46:49 +0000 (GMT)
Message-ID: <1c04321a-1aa9-44dc-9172-3c6fd33d38bd@de.ibm.com>
Date: Fri, 4 Dec 2026 16:46:48 +0100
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
Subject: Re: [PATCH v3 00/12] KVM: s390: More fixes
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, schlameuss@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
References: <20261203161527.188235-1-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261203161527.188235-1-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfXwvNFmH8SIhY+
 cXij32DntBjJBCEEGTkI6iJN2j/ct16vk3PpgWx8GveGzMpLtuz8E8yDSddhFuvqPaFNursOZY1
 xTvkl8TudfCZ/pNAMEwqzrjDY1O8M2QSzh9+Zek822kbfla4MnFuZKAHIjmGiBzcydBjx2BaKLq
 wFU9yqtrkH5YLwjGYO+CouwSCZD3qULRIveHbaf1cS2kEZKvMifQuZWDdrZ8/X8DFQUHLRM+dUg
 USwM2uHGQ+MhvYQbf3pogDmm+fZ8Jf7H9Jw4IonLOft7wTHGjz1yX/7R39dHJ/lWisQ1qP6vjgW
 mxodjNmiq7e7pTk1nv3yPCuaFZoM71wKh+m0T1QXPMJd086jTVmaf84B+nOYsHWyUhPdGE6rOuO
 094JIaJLdP9i9kUDFxm3RCpfHMMxkjl5diqphrr5HXwDLw/JtmJgNEcnavk3yLReWb73sJJVvIt
 ajZGILF7wg86n++XEVQ==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12e06d cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=vrYgqepHZn6Xc8yZMmgA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: B1pkBvlP5EMdgMVa53B_4GWPx2oid8lP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX2rIGwt4BfBRf
 bUFfWAyMg4HQMBiiw6VaxNph4OFugpDT66/8GNkMRsmFNSOSC3qOrYxM4K1Cnq74aHTcqXlqnkH
 Lxv4q7RQoAYFMpUan5fzpVtfj6e9ig4=
X-Proofpoint-ORIG-GUID: B1pkBvlP5EMdgMVa53B_4GWPx2oid8lP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040062

Am 03.12.26 um 17:15 schrieb Claudio Imbrenda:
> Fix a bunch of gmap bugs. Several patches concern proper handling of
> the soft-dirty bit for migration.
> 
> v2->v3:
> * Fix comment in patch 3
> * Do not skip marking dirty an unused page in patch 8
> * Use WRITE_ONCE instad of normal assignments in patch 9
> * Minor fixes in the patch descriptions
> 
> v1->v2:
> * Inject interrupts in the wrong order instead of dropping them
>    altogether if the queue is full
> * Remove the handling of cmma page faults; will be dealt with in the
>    next series
> * Do not drop the zero bit from PGSTEs when testing for soft-dirty
> * Fix some typos
> * Destroy shadow gmaps when removing memslots (thanks Christian)
> 
> 
> Christian Borntraeger (1):
>    KVM: s390: vsie: Drop shadow gmaps when a memslot is deleted or moved
> 
> Claudio Imbrenda (11):
>    KVM: s390: ucontrol: Do not mask -ENOMEM when translating
>    KVM: s390: Fix potential leak in kvm_s390_get_io_int()
>    KVM: s390: Small miscellaneous CMMA fixes
>    KVM: s390: Fix dat_entry_walk() with DAT_WALK_CONTINUE
>    KVM: s390: Fix soft-dirty handling in _gmap_link()
>    KVM: s390: Fix race in gmap_clear_young_pte()
>    KVM: s390: Properly adjust page size before calling _gmap_link()
>    KVM: s390: Fix *_test_and_clear_softdirty() functions
>    KVM: s390: Do not unnecessarily drop the soft-dirty bit
>    KVM: s390: Disallow 2G pages for guests up to 2G
>    KVM: s390: vsie: Fix improper shadowing of non-present host ptes
> 
>   arch/s390/kvm/gmap/dat.c       |   2 +-
>   arch/s390/kvm/gmap/gmap.c      | 203 ++++++++++++++++++++++++++-------
>   arch/s390/kvm/gmap/gmap.h      |   1 +
>   arch/s390/kvm/gmap/kvm_mmu.c   |  10 +-
>   arch/s390/kvm/s390/gaccess.c   |   3 +-
>   arch/s390/kvm/s390/interrupt.c |  17 ++-
>   arch/s390/kvm/s390/priv.c      |  14 +--
>   arch/s390/kvm/s390/s390.c      |  18 ++-
>   8 files changed, 208 insertions(+), 60 deletions(-)
> 


So I added that to kvms390/master to get it some coverage.
