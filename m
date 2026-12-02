Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206898;
	b=YctIzklj/RLGT1swpBqTshjQlaxqykHfjflw+T/wf+jtKKiFpII38HWOFlcYU1hmeOhB
	 e7ECidrzCLASD7quDmscM5krBTZNw+yAamaB4VOuC2oe5BtmlfThklZ58CRwzbV42cb+Z
	 4qigkK+v3sSGT2rK+AZVXFuTXDwYOg/CGeoMUHT05tZ96/q93zXrdjB8oMkj9fWAjG9MV
	 OTUW865qM44DE3sqpwKtrp4LVqugJFjIY0BE+zTPHe26fq9+mQg31iqyhp+4tlsWY/huK
	 wYJN9qi9mBWJCzUNQA3n6td0lPTByNQ63O9Auy6j3VpeTm9z1cWVlYjrgpB1fpViUog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h5FcJDvGhbEiM2ZkndOOAIBMlxMmoL1fmRyNWLK4ApY=;
	b=VcZHt4dTRyJEg2gXmjZTa6rkNagNHHAVB6NxAvbY9khnxw/WM+kBno5NiNrJ4HGooMnv
	 lAhCULDdQGqegHRkcy8YIpla8lDI2qujkpP+LS+qd8P3U6AXb3YdDRCblZSxWovLh08ya
	 ryDTzMumBb+lqUoJwjr6lIVBJHsK4EHswAaHRRGo8E7lhFXdrgDu8XGtE5lKQeqXpQ67Z
	 QhB/q5JyrMkabZdX2slfwIduxZrs8w9zcZsFAVNI7tQQezJXvkxuzx+/8HD6ymQz1FGRH
	 lZUb948h53JKFp1n7KYR7sRebWHwQ8U33l37iRezPvE05JZK0sTgaFxCiUgY6B7hNhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qJpBNnPB;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA6B606A31A;
	Wed,  2 Dec 2026 10:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qJpBNnPB
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274ccX4176936;
	Wed, 2 Dec 2026 10:20:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=h5FcJDvGhbEiM2ZkndOOAIBMlxMmoL
	1fmRyNWLK4ApY=; b=qJpBNnPBR9wj6jirAhObnh4BxFbvpA4Pemfl8i//vpzj+K
	/SSKnT9AanDaMa/mPk6kdnzJAXuUd8esUrwDw0D/oWohrMUfaFHq1LcrnfG6B/QF
	o7yR9QqMOOJ6AOhkLKtA1LxdGWs9aKdjvlcp7PReRwwoD6a4UI8O1V7lPSlrhT6G
	s0qULt0/+p2KOSFg2wq/Ip+q3Bl0kGdzjVjSjTVUJKLtGJMqCzJeyKhJbPIS/85H
	EHZI8u0JP+ShuZPk6tqQ5vYn0lGbGYVb7R3AFywlWc95TDi5ono4CpWufaUHFSSy
	Djd5one7ruY/TlFfCLaYSWkE1ufwfo4jfEI3PrDw==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf418v3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:20:43 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nUgx2683054;
	Wed, 2 Dec 2026 10:20:43 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9ujnmp37-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 10:20:42 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2AKbRN51970458
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 10:20:39 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B62312004B;
	Wed,  2 Dec 2026 10:20:37 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C0D1D20043;
	Wed,  2 Dec 2026 10:20:36 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.158.243])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Wed,  2 Dec 2026 10:20:36 +0000 (GMT)
Date: Wed, 2 Dec 2026 11:20:35 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
        Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
        Kyle Zeng <kylebot@openai.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
        linux-s390@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH for 7.4-rc2+ 4/7] s390/mm: always clear
 _SEGMENT_ENTRY_READ in pmdp_invalidate()
Message-ID: <a3ff1975-8348-4be5-8979-dd8ffb427d59-agordeev@linux.ibm.com>
References: <20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com>
 <20261015-anon_vma_uaf_fix-v1-4-7b977303b42b@nvidia.com>
 <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
 <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
 <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
 <6FC6CDE1-3A57-4546-8C1C-6E68352D3499@nvidia.com>
 <2e9cff95-87ed-4896-9ef2-ce712aa3c79c-agordeev@linux.ibm.com>
 <382AD8E8-026E-4FB2-8A19-76EA0DC5285F@nvidia.com>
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
In-Reply-To: <382AD8E8-026E-4FB2-8A19-76EA0DC5285F@nvidia.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXxLAlsHa9lh4E
 v/9dz1lQQKuRaBp2mVaGN67/aKWXTa2pHBmsQYIlan20+sIClQDIUTSDlHlpjkGulVb1DgDlkbX
 +oOEnfIDE7J7ZE+FB3jY6TbeBYUrLzY=
X-Proofpoint-ORIG-GUID: 3J_V-PQUmM-V8B289knyQdXnpmZ0Yby2
X-Proofpoint-GUID: sbR-oM3rcYaxXxbXbApR1lYqOilRjUmU
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b0ff0fc cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=0WJegsxWULdwesSlMQ4A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX0+tYjlBS0w4L
 Px4RdBS1PFhgq3qiGimAQRzyTbiETT+/ry9ksemeCTF6BaGxTOmDMsZAl9nxT8QyAQhZ9OIbM8d
 sgndGtf5EAEY2C5NrhNU57M26xfbFv17QbSnTCqqZ8RP5tnl2aJ63QBB3AiYfBAtmdZW9dxxyGp
 byrtDqFrf6Jj/o52BLAFXrJ/3B7+fF0qXAdsZ9+lK7eHOxgohP1sRpcmxXFP7Kt3e1gzvZZBCaF
 SZFaEsdOWjEzYM6VTWQascACHAmwolhRqc1vniA3xWJa4VUfObTGS4v0MlN2vDo+/N/4Vk8ljmB
 53wGQ2qVhimapFA9EYUOjaAewkoTb8ITlEW5MZUzEi9Rmek3Hgnw7135tcFP5B7Pdc45/72u0Ww
 TzGc3/BP87VupF+KH8TsifivqlSDwf7Rxvfpcliz8QpT264NyIq9p+0BHJVH/xGU/UUhPXpVxXl
 cW5MGSa1SUpYpU3NPag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

On Tue, Dec 01, 2026 at 04:47:16PM -0500, Zi Yan wrote:
> On 1 Dec 2026, at 10:41, Alexander Gordeev wrote:
> 
> > On Tue, Dec 01, 2026 at 10:06:11AM -0500, Zi Yan wrote:
> >> Thanks. What is the plan for upstreaming this? 7.4-rcX or 7.5-rcX?
> >> I would like to keep track of it for V2, since Patch 6 and 7 depend
> >> on it. In addition, I will need to convert 3 more places in V2 to
> >> use pmdp_invalidate(), so V2 will take a while.
> >
> > This is 7.5-rc1 material. Do you expect v2 could make it into 7.5?
> > If so, I would rather get it as a whole via the mm tree.
> 
> Yes, I am working on it.

Great! With your original message slightly reworded:

    pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does         
    not make the entry pmd_protnone(). Clear the _SEGMENT_ENTRY_READ as         
    well, so that GUP-fast backs off and no longer grabs a reference to a          
    folio mapped by the invalidated PMD.                                        
                                                                            
    Code can invalidate a PMD and then based on folio refcount decides          
    whether it may drop the mapping. That relies on GUP-fast backing off        
    from an invalidated PMD, as it does on x86, arm64, and powerpc.             

    With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears              
    _SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fast         
    does not follow it. Do that unconditionally. As noted in commit             
    7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"),         
    an invalidated PMD that is pmd_protnone() is fine for the remaining         
    pmd_protnone() users, which run under the page table lock or are            
    lockless walkers that should not follow it anyway.                          

Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>

> Best Regards,
> Yan, Zi

Thanks!
