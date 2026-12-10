Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888586;
	b=na7wvcnnYJLdGGscKV9N/6etXwMqHmAqRQY5GPdK50duegnscn77UQzAN7qIo3KGLkr/
	 rHzF6DutzUc0c9VHkCtWMnbprdTjGb4GeElVzoJGhhdCOp7z6dIHvO8lKJc3hg84TUTry
	 GLJHzbDtut69/JQCFk6hsXZVWOuMM+sjaFFiQVnsvmlQBMwXEnFuMVnbWqvV3yoAGjqeN
	 D6wUW04dgTF0rRy5Sy3Dmj9o7MAcFxVFtd/EBozba5pzX3CZFQo/wYrAKDINfaeNdH0Mh
	 axax80cCkUaRrOR06N50JNqiD+CNWFhmla3bdCoD/RC9XJXViz02BtN/LUGb/6wm8hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vDteMfPR+RTDWr2MBc4+EcO3OR0LUwXbRizxHgmIyVM=;
	b=iZ4u+C4s9gcJumAJ3USBdEjMsHfKS348oN01o7KTszXyhW0DtCIE+kIMv9siqMoWg1lC
	 0TSrmuGV4QkkRsZKstZlshreigHp3AXOZK3W/q3XXObqCIQNvs1mVQPo2OdPz2ury//e9
	 KJRJthY+P6+Ie1pZ92rM6PQFlHwmJD/APahAv/Ck6bkB+Xe1KdvwqPzTviyyv2LkouEii
	 6tqyKIwdmA+1xsPsLmB3OCWpsg6sB8J3TkagWMko/FEKctQLMQ64j3Sbq97bRKoWdfrUj
	 hxGQGgvkCowCexKGc/uW2L5x4wJpEToMrRPcfnI66fqnifugJ2Ye3gl2h+pHTER/RWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r5KgV0BI;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255E2606A31D;
	Thu, 10 Dec 2026 07:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=r5KgV0BI
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Lu2nn3495162;
	Thu, 10 Dec 2026 07:42:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=vDteMfPR+RTDWr2MBc4+EcO3OR0LUw
	XbRizxHgmIyVM=; b=r5KgV0BICCxW0/2N637QuTp0/3KHrFPpf3No0MMoYjCws+
	m/LNK/PKprXbu5N/3YhojaEnpECbBDb1Yx2bFEBhgBdoZmNtBhp81D3yVCilI6ET
	GMGEw8v5NHwMBVzZ/y2qYBF2elDUrjN3iwH+3g3I0Ahih3LSunVfxMhIL74kc9MT
	+7uguahZ1Es3QUfpBSh3RcVZ3InQpJYt7cpTLKofjrp3XizekLuIYaClV1ywZVO9
	Kw8XZ5WzCum3CAYwv/A8FbrAmzniOajID2+UjvkTMsPQXevs0XUTsyiwVLUuBlZk
	isENy672FvcySG2wqFJLQ15zZHa8+TTj9J60jgCA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qmj3c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:42:29 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Lovi3523606;
	Thu, 10 Dec 2026 07:42:29 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxurxtn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 07:42:29 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA7gRpP31654618
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 07:42:28 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D129558058;
	Thu, 10 Dec 2026 07:42:27 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D2B2B58063;
	Thu, 10 Dec 2026 07:42:23 +0000 (GMT)
Received: from osiris (unknown [9.68.31.201])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 07:42:23 +0000 (GMT)
Date: Thu, 10 Dec 2026 08:42:21 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Muchun Song <muchun.song@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Luiz Capitulino <luizcap@redhat.com>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
Message-ID: <20261210074221.8558A66-hca@linux.ibm.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: ZBQ4F0P_-MuisvRVFv08Z9cHp1NHqY6u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX6smplYgZDsV8
 upC58jz3yeACyh+FV7qMoAIjqE6ohLjCNWhMvvYGp8gRd20zhPNX/bAytXybizS/+nLXZ9mwFJG
 1r8iUbEtD16GTCYEXyhCNdhakrK5oBd9yIetrs0u6WV/LR7oB8nhpLQLULg3zc2GyMv73cmml8X
 w1zQ9cohdqjEXd6fWfz7FdfSuZj1bbKNxoZRa0tJoByHEagBcSlw/RvnE1Mc8f/izSyPvSHhBrg
 pbpsoTp3LgzrbUJJw4tbXSviG9rbMATLnbJxWXeAte/ACXNquARcdNiKPVp1NKykYUsWMtfYft6
 cVhXSdKLzARZawIqpo3EzYkB3mDCl4skaeKbIcvhVe2i8gdvOch2IlLc8kYvD6EcrbbYs+lPm4r
 I4FZaJrR1H43dn08MPiuh9qZdv1Nx2ioIWbd2imfomlTYUEIP58ahoMYffFdHFUAxqLr8mIURde
 4Uru2eruhj7Y3hXbmvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfXwyRf90Wu8Pj2
 AE5iEcolRSOita8EEG6n8ojL1gjTazQl6mLV+RKEKGANqfxgPAjks5JpuYqSpSTCu98+hIjzNV5
 nXZ5mpeLj8aGmivg3m1RSSez3D9FdZE=
X-Proofpoint-GUID: ZBQ4F0P_-MuisvRVFv08Z9cHp1NHqY6u
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a57e5 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=968KyxNXAAAA:8 a=4N-eJmEtwTWwtfC_hWgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100029

On Thu, Dec 10, 2026 at 01:54:05PM +0800, Muchun Song wrote:
> Hi,
> 
> Patches 1-3 make the generic early page-table paths honor
> architecture-specific allocation orders and initialization. Patch 4
> then converts s390 to the generic vmemmap population path.
> 
> This series is based on mm/mm-new at 74c1390e0574, which includes its
> prerequisite, "mm: Generalize HVO vmemmap population" [1].
> 
> Heiko's HVO series needs to be rebased onto this series before testing.
> Luiz, could you then retest the boot-time case with:
> 
> 	hugetlb_free_vmemmap=on hugepagesz=2G hugepages=1
> 
> [1] https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com/

I'll send the rebased series later, and test that as well, of course.

Thanks for providing this series!
