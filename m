Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197589;
	b=b6lfk2EC83lIRMty8X2pa4HL/OcciWQQTLrKObsgZEMT5KqhhppnSaLRDqLBnGJRu+gD
	 vtJRS7Y3STp+3QNi4HQUlx6FOo48WhFv7hsVW21/X7/6sg9VBZ5qP9Tv3up5n0ltyAqio
	 j3dp2BeA5MUX7KVOd9HKHzxzauZeItbF94IkL+aZpAZpoZ8vPIHSVz+Kri8zuQlJtkPnY
	 DqD0F2XOe4J0Ae80HiHegzERtMsGzqyw02Gu8KleWDJF59j9ZKqx9mCv0ACXA4/zkAKI/
	 hgkMcohTLxYMQOPJe1NaoLIy261+3/srcEnnbVuSFZRHeNciE3fJXpRkpfA0LxTkCbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9jmVY6I1i7Gz8f3vltr+H5nn4Lfj6huC+9EMcaQRXII=;
	b=YkBmWrq08H8p170N/J/g1q+czWKdV4nnLNjuLm+/+zio5+7yzzKS4EzwMOzdoozR4QaJ
	 CBD24ehaOY5SG69Hq4LvymZsGaG280cSger/ZK2NkdkSOCug6O9RNPWAZd5aQy16E7qGX
	 sQ+//iR+Q8sKTMbVo9FMGtNZcKrrYOTfDeCVm2I+fQz58Cxe5A60xSt6Cj4KogJjMFTHh
	 MCSloFXumxcmGJpR8o9NIO98Biq2+UmyaYPuuHliiAxY7UmbsGXtgwH/9pP7ZBxoMCs7D
	 pIvP/2Q7VjsflUBTEw+fIGYFa39xh/+Q7hivBOPWPJarHOPFOP0IUi0uh53JbuIlwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="h/aeIp5b";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9B7606A31D;
	Sun, 13 Dec 2026 21:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9B7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=h/aeIp5b
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD9h1AW2450464;
	Sun, 13 Dec 2026 21:32:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=9jmVY6I1i7Gz8f3vltr+H5nn4Lfj6h
	uC+9EMcaQRXII=; b=h/aeIp5bLy8OEDnDuuOZlKcKjDtLjTr84a6zNR409uuan6
	90cwC7VA8wcARghEkCiFeMAkLP5+GGb00PtCzdPY+gGHm7Am57s1ke+HjULP7lUf
	R4a2LW/8qf3Wsqv1X8kPBst95aQn+fXWGrMzgLz9SJadRZRmCW7y9ij8VY/DIYMV
	l8DCDBtRQMUtDIbNGAxHzTin/aVFSywf1C+tnNt1Hlj0XKVjMl9l1yd5HIShghFT
	wshrIl6j3JH+o/bwHv5+8bVjgf/G1YS5oxRAtHTTtV9WY48EQDWna6KBveelKS39
	VwHJxSqVA9tQpfJyXp0RmLnlX8wYKV52H2AQ3Rfw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjb5u7a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:32:42 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDGuEje3004655;
	Sun, 13 Dec 2026 21:32:42 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9yabsh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:32:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BDLWePv25690756
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 21:32:40 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F81D58059;
	Sun, 13 Dec 2026 21:32:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4678958058;
	Sun, 13 Dec 2026 21:32:37 +0000 (GMT)
Received: from osiris (unknown [9.87.133.177])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Sun, 13 Dec 2026 21:32:37 +0000 (GMT)
Date: Sun, 13 Dec 2026 22:32:34 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
        "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>,
        Oscar Salvador <osalvador@suse.de>,
        David Hildenbrand <david@kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Michal Hocko <mhocko@suse.com>, Arnd Bergmann <arnd@arndb.de>,
        kasan-dev@googlegroups.com, linux-mm@kvack.org,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
Message-ID: <20261213213234.13603Aeb-hca@linux.ibm.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
 <20261211193500.17564Bed-hca@linux.ibm.com>
 <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
 <20261213174504.10198Ac4-hca@linux.ibm.com>
 <20261213115245.20c142ab563fcf258b116f2f@linux-foundation.org>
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
In-Reply-To: <20261213115245.20c142ab563fcf258b116f2f@linux-foundation.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: RVMs61ZIRi18-m8PDHyIv0E4RhoJlEO_
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b1f0efa cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=B9Ex7STjvZiVA8O2eBAA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4NCBTYWx0ZWRfXzfXIkJste+AG
 omBlDYhBsXHXvroFQqfZLib5Tqmo2XhEB6t8hjaNTbfRWq3D32TpC0ti0mEl3BXo0ApAJkJKbRO
 dt1VQPPsWVvtohimAa7ZRjBG5syqYS1D19phQ2XtQXURZLwsHx2tob5vTMwE4zL3u1HzunqAtlo
 Jn/zkaoJXnAiRTGHGvpGud9shfZGvqXU6DV0Ho2R2pXtdJsfA7TG00likBKnGqNS9Ikw7UTBc/s
 DfFzLgrgqyyjEqGnj1pHm9gVcv67elTC6E6TWAsVno9cvg5g2D2lMf+HID8KXWKTQRs5/Ob0Swd
 UQBG65lgN5Yg1EQVYzqe2/W/mONBmJvE2WAW7m2A6oVhqrC0F5xx2vYkSQ8YOA8dX7crjwR/WiG
 IXNhGDyrV7AiosduDTqA1xk4SBWEuZVoLBtFyr5TfutadpDzjH27ku9x4DLLWom/ttNJnARQ/yO
 hb2yWOXUlDE+xaeNoKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4NCBTYWx0ZWRfX+nf38LqJSKNZ
 rtVhWlgddcbih3kTJZETHMf3SAVh4Py4HxGJdpXwYukFDZ8bfrlvyIuFmZO8FCMmfsbLtYxmes6
 ZBqpg/aLh9swKFG5X/A2j+QlHUPkQIQ=
X-Proofpoint-GUID: RVMs61ZIRi18-m8PDHyIv0E4RhoJlEO_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130084

On Sun, Dec 13, 2026 at 11:52:45AM -0800, Andrew Morton wrote:
> > > >> This keeps populate and free in sync and restores the previous
> > > >> behavior (the out-of-range chunk is rejected at memremap time).
> > > >> 
> > > >> Please note that this will still trigger a warning, now at memremap
> > > >> time instead of memunmap time.
> > 
> > Andrew picked the series already up,
> 
> Well, not officially ;).  That's why I suppressed the added-to-mm email
> storm.  I added it to mm-new then forgot to comment the series out when
> rebuilding and pushing.

Just when I was about to prepare a v3 on top of mm-new :)

> It's super late in the cycle but this series seems important.
> 
> I'm planning on getting all of mm.git's MM material over to David in
> the next few days.
> 
> It's presently looking like I'll have to accumulate a little pile of MM
> material for the second week of the merge window so we can squeeze this
> material into that, if you feel it's important?

This has to wait then. I think there seems to be quite some confusion
which shouldn't be resolved last minute. The warning (or better: the
warning from the previous code) should have been there too for Luiz
and you, but both of you seem to report this as something new.

I guess we first need Muchun's DIRECT_MAP_PHYSMEM_END fix, and then
try again.

> I do think a v2 series is needed, please - something which does oops at boot!
                                                             ^^^^^^^^^
That shouldn't be too hard :)

Please drop (or don't pick up) this series then, I will try again next year.
