Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828426;
	b=LzUQLgp2bP5XfO4vzl+fwV6TjkdXa5WAIwBfc4P3KvZhDkKK9wlBwDgCe5BWwb/LhalP
	 Yfn2XroRNVbrjEzndLahiVEPWadv2owrPuu22C/kA23ESoGympbW1Guk9Z70xWLHEjuik
	 7AwVuYdVp4GMm7rL6qPTNRo7aDmJ5MweGOxwfQPHFZWCE7zbOJNRQ829SZAzTjYfl1Bd2
	 TEpq9uM2NjaWmYoklrXRAlqX8dxF1osZ65b1TwJ4cEvtiCmRsxQxd/p7xWPeinDt1OD+f
	 dd1uheD2VV0KtQipLJ31wK47KXP4pT33nZnpJBJBRlDfgT8cFOaFOguB7reFF56j0vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828426;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qwQb2/WayeboWsWBMBiXl6Mnx1egOWwrGn9MjEhMlAY=;
	b=UkLl+g08vEf8tP2wGV4XOgXJa7RClicJ4yioMLVtIxsZss5QCkpmh6/qKKD5ROLWZMNA
	 2ZZZ5srh+3/Gg+sW5470+J1SYptL7yiz9ilkjqs2qCH5dvePXLblNIthuY9iaut9t867Y
	 3N6KnngT9vUSKC0JdzRvq4KyQWCNDQLY345s3zcNjK+wnx/oMajhRi+BbAl0FsJns6B1Z
	 cXaLADkdkmvqM1Zt9DNcoBjskAmtgHDPa6tVEGnfZvnB+PY8cMuQN/h2TR6HE+l29DFeJ
	 uU+oztgekPAMqqcdcu4fJ+jTjvyjrCs+apmS18p4+V/hQMsmkZ3r9TNKMFhdIQI02Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.ibm.com;
	spf=pass smtp.mailfrom=de.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RVWdznyB;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DC5606A31D;
	Wed,  9 Dec 2026 15:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RVWdznyB
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUBdi3645438;
	Wed, 9 Dec 2026 15:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=qwQb2/
	WayeboWsWBMBiXl6Mnx1egOWwrGn9MjEhMlAY=; b=RVWdznyB3WLQ8/3AvjvVqm
	uFcyWAmGqxenIQXccmxNXasU/GHGe+8WlpD2Iuzae8iC0fQxmCTcOeMP+CMXhaxL
	k0cr/6yH+tNWQB1Q4FIyB/h/Gr5Fa4JD/HvGaj1GAkpuud4U/N3Xs12qG7eRIs1y
	jQ0RTVYAYQEup7IcCS2y/X76hxWExW6OkMFwIAL+StKIM7YbhnEIY2vkU5OYgt6G
	WggNAF5NVpLRWfTr1pIC8o6zN/z6SH5i+P61oB7S0LUO5QhdqlWnZ0UgFMheQek/
	sGQZ1PF/z1StCjlOW4WwrfNvJZ0eO/XrSaCKjpSJdjh/F/zknneSClcg0jAnhc4g
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43c9qg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:00:22 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AYKdt2500670;
	Wed, 9 Dec 2026 15:00:21 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehf73u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 15:00:21 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9F0KVn31588882
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 15:00:20 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E95A958065;
	Wed,  9 Dec 2026 15:00:19 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AF46D58064;
	Wed,  9 Dec 2026 15:00:18 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 15:00:18 +0000 (GMT)
Message-ID: <8a8efda7-cd26-4f11-ac13-b1781b539d17@de.ibm.com>
Date: Wed, 9 Dec 2026 16:00:17 +0100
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
Subject: Re: [PATCH v3 5/5] KVM: s390: Fix dat_split_crste()
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, frankja@linux.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com
References: <20261207170946.56593-1-imbrenda@linux.ibm.com>
 <20261207170946.56593-6-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@de.ibm.com>
In-Reply-To: <20261207170946.56593-6-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX8sYoUO7ZCiLj
 HMTqgaRujcPpaDlkHdOwRnyI+HzTFt6X70p3PZWYOuhh02/lZu9S7VNxwL9TjYU4B+bLS92aaZx
 kcaHMU2SsbjBNXMdpsdd9kAlzFAyIHt++BEnkqLnD1YnizagHYKeHPQ/hKN2ksKlTJ8MM6BRhSg
 s5ZKULmtMkrkq8oDutZAEe4P9krgcWf6gzpajV+QQQUVdHNo7yLgJcQF21e9ZrbZ5Cl6RsUA5lr
 Zzy1AHozbQR1RGVgqct3m94VZj+xjatYMrQPewYsJtuHIt8KzgJ1oxR/+KY3x3PpMdnE6n42aRI
 N0sIinyI1Xl0p/M21uTeY5UtcJolEyOGF2yWM5CrcTohKUGtgYXXwVllZcUAfRrcQ5Lweb0ACSx
 Iv0chac3MhDpkoPSdV7K7Hm3iEGIZ5wMpnh7Z3hlPbH7LFm0hwxJ9hA0IoBynY3WQ6Cc0/YhsB3
 Hj4Zn6PxuDug10vHiNg==
X-Proofpoint-GUID: xDT1fdwC55kEG02f5r1HEO7V359TTkE9
X-Proofpoint-ORIG-GUID: xDT1fdwC55kEG02f5r1HEO7V359TTkE9
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b196d06 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=3zFSZj0q5kcepC9dq4MA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX/LQINfeK723s
 YMBAGMzK+juZX3Xly44yjA81RjQ2wk439hZplEn3YhF0neVVx22WfYuXuzGEKZZmyJlc12D3Rxc
 c/bKg4wlXIyI5C1LuWL+e57eH1eyQVc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

Am 07.12.26 um 18:09 schrieb Claudio Imbrenda:
> A large region-3 entry (pud) might have stray bits where the segment
> index is located, which is not a problem by itself, since hardware
> ignores them.

architecturally those bits are reserved, so in theory this could change
in the future.
Luckily this is now handled by patch4 now. So this patch is just defence
in depth?

> 
> The problem arises in dat_split_crste(), which assumes that there are
> no stray bits. The stray bits were not cleared and could have ended up
> overlapping the actual segment index of the split table.
> 
> Fix by clearing the segment index in dat_split_crste().
> 
> Fixes: 2db149a0a6c5 ("KVM: s390: KVM page table management functions: walks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> ---
>   arch/s390/kvm/gmap/dat.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
> index aee22867309c..02bc874d004f 100644
> --- a/arch/s390/kvm/gmap/dat.c
> +++ b/arch/s390/kvm/gmap/dat.c
> @@ -302,6 +302,7 @@ static int dat_split_crste(struct kvm_s390_mmu_cache *mc, union crste *crstep,
>   		init = old;
>   		init.h.tt--;
>   		if (old.h.fc) {
> +			init.val &= ~_SEGMENT_INDEX;
>   			for (i = 0; i < _CRST_ENTRIES; i++)
>   				table->crstes[i].val = init.val | i * HPAGE_SIZE;
>   		} else {

