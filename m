Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139753;
	b=2yGt2OObIQRVil9UYU9g2T5TbBymzEc98KczzTMLkcUIMBwhJRPeYawikChXxd2HPuJW
	 usFQucYxEj0L4VYW1KRjWcT8X3HrNQ55u7Xsw+qKmc41Bbs4YVzaxmluHhU8IJf05Ll1k
	 FSq5ty///MM4thQccVHITDWcBAGThV2ajcxMaM+BoXx2RXACtdPKlrx/1TZX4K3DhLJWY
	 2kTj0av1Yg6lt1gqR1P5rluyq6XbUpoEb1KMpDDAFVXSX61QDBtGuYIdLfO0X64te2x5W
	 PzG09XqSY/Lz7wwshak4Wg+u5YEQXDlm7a/YOP6gwhO6ZSeLEn/BvXesyCOedA5qwJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139753;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TZ8FcjrmBBVJidCmNpOWEjyB+WqQ6i1hIE92pJPzknc=;
	b=3G+O5kKWblt/rsEEdKIkgq9YVbWXvdZ05KCVuiSrzw8e8zBTAYu/kIAjpo7CZ+7yDciG
	 8GHrZBSuM8tNltx6sIuBpiLkltj0qGxuldAQxi5PYBLQAFphw3fyIFB7Kth0r3daILlad
	 ohZ9GbaOmIS9MB/Zu8oZ2WZGl9zgqi8H9WZ5ohtvXcx/SVTunr77WtLYVPexA3eU5bo8f
	 9EetSMNFNJKOmOKFTQKK42QSP991pKr/VZB+FRoDao4U4X8QVIK9pb22P2nmTiaXebGU0
	 Dv7u/U13dGIWP7PeGcHBnkIEZNFFYMecGygAlMopsktvtlgYo5fAXFs5N7m15vLvSbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XK1thbuY;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE30B606A320;
	Tue,  1 Dec 2026 15:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE30B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XK1thbuY
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F5nZJ2132221;
	Tue, 1 Dec 2026 15:41:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=TZ8FcjrmBBVJidCmNpOWEjyB+WqQ6i
	1hIE92pJPzknc=; b=XK1thbuYggA8iATISmEx7OUPhN4ioIjCZ6CCHqrt9xb38/
	4sggMy4lmuGWhwpOxx96MSydAbz8xLWi/l57gupV1Fy6gjIInO7clrKT3K1/U6Tw
	cwymUdIKaX3SB4SCzuyatI1x1331u94IjwguyN3K6pRC073uvEuWEc0Pw9mgg/GE
	mwplRuxkcd/uQOj50s9XibLJRlwKvN7HN0+jg556dTgF5f2CDWAFVzJH+Dxp8RFP
	Lh+L3iP8yA3wOyVsVtfdww59NsZZWdt308NVzi1BLC2JRICTn/C6uLz00EBFJOqC
	+MLXG+aURpuwn+8V/VsCfMkbkVktRsN24QX51r0Q==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5wc26-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 15:41:53 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1FDa8c600022;
	Tue, 1 Dec 2026 15:41:52 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq02rm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 15:41:52 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1Ffm3v56492362
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 15:41:48 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5087B20049;
	Tue,  1 Dec 2026 15:41:48 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9DEC620040;
	Tue,  1 Dec 2026 15:41:45 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.111.55.67])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 15:41:45 +0000 (GMT)
Date: Tue, 1 Dec 2026 16:41:43 +0100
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
Message-ID: <2e9cff95-87ed-4896-9ef2-ce712aa3c79c-agordeev@linux.ibm.com>
References: <20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com>
 <20261015-anon_vma_uaf_fix-v1-4-7b977303b42b@nvidia.com>
 <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
 <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
 <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
 <6FC6CDE1-3A57-4546-8C1C-6E68352D3499@nvidia.com>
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
In-Reply-To: <6FC6CDE1-3A57-4546-8C1C-6E68352D3499@nvidia.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: r3srgY8WudDnJiRPbhSwncluznf_aexG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX6Pq0I5O5pMNJ
 L4OzKocUn/oFU7i/n2/P71j/558tAAcUSeCe8P/hlk7vF2d2gAvmcVg85zpVaT0dCR6cGnLlR/b
 CDhbkdRWtuITTJo3usHJAXwxygiIys8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXxPCoPMKRZmU0
 VxfJt9Q738UPlO/Kz4c7WcB+DiPatl5ncj9sI8Jd1dvlivFo+2v8OYLk+8U9LXINga8SccayZhS
 cRBneb5cOK4T490cWk9nktfGZezXaQJizaHNqthoyDBz4KHKA47f88aBhOMf4hT3LAWWSi2s6SJ
 cV/iBrV5alBL5spkS4vKkIsnXLja0nj/E2AkxxleaPErp0WQ64fQTVijyVOGLenVdznB6MsrdCp
 Uv4n68E0KTdmd2uiuaPzMWYia3V17tvYYHC6DDuelTrQwBPAs4t9gKkZjQ59y6CavpCDh+pj95d
 qgzneOwXQ1C4RW2C3eDZg2X5ycSzHK8O0rsdDt5EFZAeJL9IGu7wt6Hbg/G8FiXAVlCWZpFpevF
 vyzhBXPKmSFSuE3piyM9Sw+lxhs1KFxEC60BuFjcDsEuA/tJO5J4S3+L8Nc8cZETL76VErLLL1v
 n9lzwIZallZ1JogvsOA==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0eeac1 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=WclinOlt2HLyO5f_3UUA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: DzVVj1L6uYqMNTX_AhGqIamF7Ul0HpBn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062

On Tue, Dec 01, 2026 at 10:06:11AM -0500, Zi Yan wrote:
> Thanks. What is the plan for upstreaming this? 7.4-rcX or 7.5-rcX?
> I would like to keep track of it for V2, since Patch 6 and 7 depend
> on it. In addition, I will need to convert 3 more places in V2 to
> use pmdp_invalidate(), so V2 will take a while.

This is 7.5-rc1 material. Do you expect v2 could make it into 7.5?
If so, I would rather get it as a whole via the mm tree.

Thanks!

> Best Regards,
> Yan, Zi
