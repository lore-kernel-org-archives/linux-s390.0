Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841274;
	b=UZjnUoo7Eh5MRc7qMrH+QjdsDZGCi/XcNnC9QVTZT+VLSOMU61Y0/1D7GGO7BEhwy9CE
	 dfhtSaqzuvZHj2xmvp4CALj/p72aChMY+YLSHRJ3ruZAWiDLengr6Uecguvirq+Db5mj0
	 C6yRUXQdhWLUO7GMRDiRPC0sy/O5i3G1wEi4SFz95CcbxOgd1HI0eId3JPHfnR7KlFzIg
	 JnchRvvJyRIBCyTL1y9paCNUGd3F+NbNnH+8rrjzm6MTPIIaohztigrES6EXhQXqdCt6F
	 UzKFcARpd7q6kVoxlSolqHMXKb/XvOhl+C5+VlGIYFNoPdW5MgTEpChq+RtiYhNl1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ix9fZ+PVSQTgt02VukzjJkdJJVicW36VgwGxZwOTtlY=;
	b=kjTgF5bqLvOv4GuQRK8uyhYstiWP5wgTiKx0Dp6DP0ubuUgk3gLz+sDO29T3sHIxva3T
	 zRamTCztjfc0CjcuPeWr/S27Dz/M/2oUnU98Ghvxzn//E4lhuhdVzdIMd3RJi41qma6rn
	 gjtPiNU+fOf3+aY9TYzzz+eFvD9Jyvjua/oUp+kdv/sqy+KZRF8zjqNzkeLnA6vcLspeS
	 yknmX195tiV2v/ArkZuq3bKPiCN7vsfVGjydSHYTKp0ggWK3p2Agrhs475cE4gixLu3pl
	 xf5+0UH+GwvWeG8gCnijNEMxVEWTu2K/5+14bKlvkeEsXUyjydrbfNTXW0XatI69XNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GAKU17ZT;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667CA606A31A;
	Wed,  9 Dec 2026 18:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GAKU17ZT
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUGEp1844539;
	Wed, 9 Dec 2026 18:34:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ix9fZ+
	PVSQTgt02VukzjJkdJJVicW36VgwGxZwOTtlY=; b=GAKU17ZTxcNllho6IdhOuM
	hfh+jAaW6iDJkF7+7lPpPHOu8JL8kc4yFeYxpWfcTByZ5NfZm3e79hvPsR075ce0
	a2+5vBByinaA/Z/vU5tgyOIqfEGANly2w6yNE7LkaCQZm6yK63nDuuvFCuSbm1Pt
	dN5Veun7CC7RICuWse0tQFm/3GBGaQJBrbZY23Pi76QKEs1aaZ4RbyIjFYSTbjoK
	X3zbiPc3S/liHoMSrhnofnJu9kONhMUsUo6u9vQ5KEWe74Y2SdvmqhnGHc05ED/S
	jLBoLu1yR2p9LJe/To6CV5M2SdCH2mnQUBu1GoSsUx8LGcJDfHl/vTY8+rwMR4PA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qw86w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 18:34:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GV1sX656041;
	Wed, 9 Dec 2026 18:34:31 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jes84ky32-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 18:34:31 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9IYTa354329854
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 18:34:29 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7E40D5805E;
	Wed,  9 Dec 2026 18:34:29 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4335058052;
	Wed,  9 Dec 2026 18:34:28 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 18:34:28 +0000 (GMT)
Message-ID: <23ae8931-1428-476d-8a4f-dade337ae892@de.ibm.com>
Date: Wed, 9 Dec 2026 19:34:27 +0100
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
Subject: Re: [PATCH v3 0/5] KVM: s390: Even more fixes for 7.4
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261207170946.56593-1-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: wtotK64XANZYuhjo7-Fdgz43k7xp4bBx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfXwpbj4Q3cV4Di
 9D989t4fZ9uDxFD0aVEdG8cfj7YIxyFGJyBB7AWfQrUz4axYdL1LbfWd+wBsh1wrFZX4JB3mZT/
 tRVOyE8XquySoeieR7PuPS8hc5CU/u+W/uoCkimwINYMWh8E99u0mzlTYgSpo2alpZ+6Xd2ogcg
 sNfMzPOxxJ+XUa9Nbe7nlZE7lYYbt3VVZaHAc+/agXwdhaZqeiLk3hN+DyQhBoupCCFEpSTT2EC
 WnC2oyjtHAxyQLdqUe/85aiqYNmQ3ZcAtyYJYW+nI1SE6yOg04A+AtwAtF2zPBV70k2cUYsC6cn
 zbf/YLIJhlkaYW70KmVYz3NAnD+8w1wQGCzElR4sj4CxGwDfLjXpqMCnvO4k1Q/aznkfzu9lac9
 3eNUmaIl1Qvxw29lxobB/KxQCwVif5TqFvRsSy9adFYZglHkeY7l8KDcjxEOuN0RJBaAfC0vEmM
 Qy8KRIBamFax2p+TqVg==
X-Proofpoint-ORIG-GUID: wtotK64XANZYuhjo7-Fdgz43k7xp4bBx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfXxdQfBWiJma7x
 lIYLHuD7i7XIvBxc8ZpktQGsJadiNm6rQs+cgubyHTYCC3ORFo+PjQBdDAqcB6mTLLkot9Da52B
 Gd8YL2xN7tSp5DqIUA8sg30nd7ltu1g=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b199f38 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=BbGjsJSve2LkX-SmnBwA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090069

Am 07.12.26 um 18:09 schrieb Claudio Imbrenda:
> Builds on top of my previous series "KVM: s390: More fixes"
> 
> When the guest is using CMMA, only allocate the pte tables, do not
> fault-in the memory at the first fault in the segment (1M block).
> This fix was postponed from the previous series because it was not
> ready.
> 
> Fix a few other small but important issues, including some races and
> stray bits in page tables that were not ignored as they should have.
> 
> 
> I am afraid this might not even be the last series of fixes for 7.4.
> 
> v2->v3:
> * Fix handling of storage keys in patch 1
> 
> v1->v2:
> * Perform top-up of the mmu cache before attempting to allocate the
>    page table for a cmm first fault
> * Explicitly compare the table type with TABLE_TYPE_REGION3
> * Minor improvements in patch descriptions.
> 
> 
> Claudio Imbrenda (5):
>    KVM: s390: Only allocate page table when cmma is enabled
>    KVM: s390: Fix race in handle_essa()
>    KVM: s390: Fix race in _do_shadow_crste()
>    KVM: s390: Fix _crste_fc1()
>    KVM: s390: Fix dat_split_crste()
> 
>   arch/s390/kvm/gmap/dat.c     |  1 +
>   arch/s390/kvm/gmap/dat.h     |  5 ++++-
>   arch/s390/kvm/gmap/faultin.c | 27 +++++++++++++++++++++++++--
>   arch/s390/kvm/s390/gaccess.c |  2 ++
>   arch/s390/kvm/s390/priv.c    | 34 ++++++++++++++++++----------------
>   arch/s390/kvm/s390/s390.c    |  1 +
>   6 files changed, 51 insertions(+), 19 deletions(-)
> 

Thanks, queued on kvms390/master.
