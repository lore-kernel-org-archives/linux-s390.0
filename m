Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862230;
	b=0Uq3yRgUjSxalUzVL91+5cko7EmXaJN1XnFla/ML90gkiNEoq4WHpdI4zv5PdlWgsPdw
	 thE3XdXTScsgE2SbZ5dd1HT6RkbMgVSNYl26Pa3wTdaYMkLQHpoP2sBwg59PE4WZ8erMn
	 +uBW9Ucc0dicCYwtqrFMKbKgrUeKKnbpc0dSAaoLYr8AC+aLkcaLCzdee864UA2tilA5J
	 4hn4BOZZW5YybZyPZ5RJ9ZMXH5+7oQ/ukqImIHlh3B62uqWLH56c0BtWFrUsi8379nZLI
	 PTas8EirIJbLdKZaWlPszG4oHVegIADFL/Uc8SoH9p+64VTo28s6tqqfNxEKRD8TqZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=foQrf2RKpVbQyAi29qjLuBpttIxk/I/78Ka3+jJ77ys=;
	b=RC5KwA6db1ppDSKzxI/u+D8cBJKtzns/ib29SMVP0RfnZhxudDAI7NEn/uCQA68jZENs
	 jHr50fbzHGJStBpmlJOu/sDD1KBL4m+wto0jz6kPvVNwfqRsBVnMxRGtT/K/Yy30cCP+S
	 Q1KltRFfLTRmV/YIfBzmSOrtiWjX3/0562vaG6luV4TmCaqJFivJUdT2YnW1/+rTl1tLP
	 rPzI3bn+LEx9/8YlKF0q0LO+6n5fWUfcE2FPCKoi7yNxjP6t+o3PSP9kcng5Ofj4Tf2j0
	 FaSrepJsJbkH5z5ZdH/vg8r7MjoDzF35fNp5dHJwnyh6ac6KOKPwHNSfhLf1uRKnw2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NnlbTAdi;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C429606A31A;
	Mon, 21 Dec 2026 14:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C429606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NnlbTAdi
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUKWN1444502;
	Mon, 21 Dec 2026 14:10:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=foQrf2
	RKpVbQyAi29qjLuBpttIxk/I/78Ka3+jJ77ys=; b=NnlbTAdiXxjUf/2WfKLHpo
	qZ/Zbm3FCKsvklBdG3QfZvqOZRjJhkAB407gJLzPk+A7YOSED2kVuGxVAdUtaWFG
	80lmfish7DWNZjA2ZodNiztyqFOhohV2Mj42ghIIFZbKGkXXemkDGLmicEQG9LK+
	OcNv5IJ8xIKPDXK5E+t7+cJ1LSyU4ZI20ZyvrehdB0SzVI9igrncyk05yN3ld75R
	Va23JkdYG49DZQchJHCWQwYAaiguieiQGrv7uoH9RL4UCi/rSIzvYIC00PbhaeWE
	3Mz5veUS7gpYhKSGEvrW0vCNCoP+l+zFC/D9l5F56vxse6IMjx3NtFBJa0+QWegQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk8xsq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:10:28 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYHch3326986;
	Mon, 21 Dec 2026 14:10:28 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xycu7t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 14:10:28 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLEARCk21299720
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 14:10:27 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5A84B5803F;
	Mon, 21 Dec 2026 14:10:27 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B78485805A;
	Mon, 21 Dec 2026 14:10:26 +0000 (GMT)
Received: from [9.61.137.152] (unknown [9.61.137.152])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 14:10:26 +0000 (GMT)
Message-ID: <ff6b073b-e4e4-43ac-94b9-22d748fe7b2d@linux.ibm.com>
Date: Mon, 21 Dec 2026 08:10:27 -0500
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
Subject: Re: [PATCH v3 4/7] s390/vfio-ap: Hold a private NIB page reference
 when a reset is unconfirmed
To: Matthew Rosato <mjrosato@linux.ibm.com>, sashiko-reviews@lists.linux.dev,
        linux-s390@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Anthony Krowiak <akrowiak@linux.ibm.com>,
        Jared Rossi <jrossi@linux.ibm.com>
References: <20261211183954.526982-1-jjherne@linux.ibm.com>
 <20261211183954.526982-5-jjherne@linux.ibm.com>
 <sashiko-outbox-264467@kernel.org>
 <1da9a6bb-9b21-4baf-be7d-a6d18a9972c2@linux.ibm.com>
 <3cd63fc3-fade-40c5-b791-2ca212ee772a@linux.ibm.com>
Content-Language: en-US
From: "Jason J. Herne" <jjherne@linux.ibm.com>
In-Reply-To: <3cd63fc3-fade-40c5-b791-2ca212ee772a@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: RXKPNU5zKEV9Nhi-OkUdupitn0SsUszv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXxj7nq1At7Gs6
 6p6Ij4504RbMI92lVS8tXWrUP4UDMldsxLdH2r73k+xGVoLJAuduVD6FAGG+uOezWjsM02xdg4X
 TiyCY5z3xUlxzV1R5nrDueTM08NuvUk=
X-Proofpoint-ORIG-GUID: RXKPNU5zKEV9Nhi-OkUdupitn0SsUszv
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b293354 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=dzqxYXk-TiCgdiES:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22
 a=4kBkZK-MKesnpWwssucA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXwvuVi3hFWaB5
 y8DJK5UHyy3J5lHr1FALVbBTu89JMNWFuO/q7oxDhd1LVPkr1ONGnGGMa5SaMmGp3Gb7oCgTcZz
 ohS2RnMHK/ObUscW/xiuXVj249XXxl9E/GpIPi5Y1L9SotmqWdetpb9JmDhR1w3Abs59FDvMdCg
 9qnnaAI7vhlPc1+kH203J1HdGTiDCMWLclYEfpiT3w5+P4339U3zouRIUv3PTxb2sZSGxjfNViv
 zow44nPQYU2ZEg1i9TQpx0ikm5njxZBAv/Gdaooth3BN4bqX2h1IiuB3yFcHSp7j1xtH4iEOQ7a
 uP15W/8rhX1yN3DXSWv381c+mT0Re1vuDzNJfesNZ+u1+pyVKaXxrMk+1il0ohSCg1lJzr830QI
 Z9c2SpTDrnKDVQNaSjN9TeCAYazeb7L3hQ/eL5LB7tNxQUji9Eb12o7V9+NC8qDWOkwWQz73FZj
 Sp13zGX0+MatWmk3VoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033



On 12/15/26 10:06 AM, Matthew Rosato wrote:
> 
>>> [Severity: High]
>>> Can unprivileged VFIO userspace still leak unbounded host memory and
>>> bypass
>>> RLIMIT_MEMLOCK via VFIO_IOMMU_UNMAP_DMA and VFIO_DEVICE_RESET?
>>>
>>> vfio_ap_leak_aqic_resources() takes a permanent reference on the whole
>>> backing folio (including 1MB or 2GB huge pages) and immediately calls
>>> vfio_unpin_pages(), which refunds RLIMIT_MEMLOCK in
>>> vfio_unpin_page_external().  Because KVM only intercepts PQAP(AQIC)
>>> and not
>>> PQAP(RAPQ) or PQAP(ZAPQ), a guest vCPU can keep the queue busy or
>>> resetting
>>> across the ~100ms retry window in unmap_iova() -> vfio_ap_irq_disable(q,
>>> true), or across the 2-second timeout in apq_reset_check() during
>>> VFIO_DEVICE_RESET.
>>>
>>> Neither path clears the queue from shadow_apcb or the guest APCB, so a
>>> non-root VMM can map a new folio, re-enable AQIC, and repeat until
>>> host RAM
>>> is exhausted.  While earlier discussion noted this as deferred to
>>> follow-up
>>> work, both paths remain reachable without elevated capabilities, and
>>> VFIO_DEVICE_RESET is not subject to the VFIO DMA-unmap unpin requirement.
>>>
>>> [ ... ]
>>>
>>
>> Addressed in my reply to Sashiko's V2 comments.
>>
> Looking back at that comment, I agree doing it elegantly could be
> complicated, but I wonder if a simple "quick" fix would be to put a sane
> upper-limit on how many times we let this leak occur before we simply
> stop allowing VFIO to acquire new resources at all for the mdev?  That
> allows room for the error to occur naturally but could put guardrails on
> runaway userspace?

I took another look at this. With huge pages being so huge (up to 2GB) 
runaway memory leaks get very severe very fast. Without a way (hopefully 
coming soon) to eventually reclaim these pages, I think it does make 
sense to limit the damage. A solution is coming in v4: Limit to a single 
leak per queue, then fence the queue until an administrator takes action 
to unbind/rebind. This limits memory loss to a maximum of (page_size * 
queue_count) without an admin overriding queue state.
