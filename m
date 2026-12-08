Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741464;
	b=EOjb/Eh++AZ+Xel/FMq+QgqFnvl9/L7lfz83Ulc6sBxfk5whCyVvXg8DThuR6WKyu0Cn
	 oDIBtihtJAbBr6tSNnc9w+mBafZP9c2VpsC2V8Q31aOLMYnY0GZ0CHr1mQP0VnFQ4Oy7T
	 yK+P+59m1Nq7sIYa7kCrqjalYT1iKrA9hKOMwKJA7DLCzOjVWr2vU+8cs6UUWaqVYdmI1
	 +KGbmjMBAjhK697q6VYbJINDUa+6zppNkhUFJETqpvPtWdiqVFOyQSvdqr6JixAQULXSS
	 WAoDkmSebFAijkAGsY4o47qE/5/V75fk5owwp1mkQffUECyy33SMn68J6klQt4Axlwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=57wvvgEeqzJDBDLsT6tubSLnOKR/HWvknpJgveivXg0=;
	b=NHA4DyLRTcD4DQoFo+pOrlv+Pb3EiU4ZL3kJ4OST3Ar4KWp+R+Bx40RMZ6g++BSkaQvT
	 TrB3AI9mi289ImELxHAqXpPNHg6Ii/HQFy0msSq8qWQ9eF0GwST1XuNCye7VuCAvC0+yt
	 Tv00BjoaO7hyi3bGo20O8CRCaYo8WUtWvFuahbkmldiOHKjp4fnw53xEBxkuh76soixPY
	 q5Amf4W3YuUdaD+4qk1787Fz5Q82C4sQulKVaKnFTSL1owFPVehDa4gjRlXKYQMi7ELEz
	 G1+B6Bl6RqdFu+Yr2373nEht2juyen516bEZ0XgWkF7eejAtnnrBEU5oY9AxB7EcgvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="LEl/fRf4";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAF9606A32D;
	Tue,  8 Dec 2026 14:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAF9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LEl/fRf4
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CVHxk3761912;
	Tue, 8 Dec 2026 14:51:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=57wvvgEeqzJDBDLsT6tubSLnOKR/HW
	vknpJgveivXg0=; b=LEl/fRf4OvpVxlQd/65i1GjMDkpYe8HvkZkJQCLwXGJyHA
	SuoYZyngdtJsRN1Yvq1qcXO72U8mF4I3VCbBwpcoNkfYXbvH4/+dRpNKangKhRYb
	a6ChBPNEvX7S29tV3R5vq3kpm9t9yGNRLDPOxft1rqLbB8fxtGktqU5AII2L9p9p
	ZIKBj34iVwdpO5ZAzQyJeyETt1htYyWVkW7+u2SOeD89oK5EuN3eyf492oF6gscd
	FE1XS008Ip+JNmgOwDQkLG7rBzomk3FoFvFzb3s04CtCv8Xzvm4dc0NBACdNnwOC
	nWMvDhkh5GaGnpV/2u16u48fSv0s1Ya5hp/rSeBA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7kpnq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:51:00 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnMsh1512386;
	Tue, 8 Dec 2026 14:51:00 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee28177s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 14:51:00 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8EoxTn27591374
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 14:50:59 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4418658062;
	Tue,  8 Dec 2026 14:50:59 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5FC425805A;
	Tue,  8 Dec 2026 14:50:57 +0000 (GMT)
Received: from osiris (unknown [9.111.59.197])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 14:50:57 +0000 (GMT)
Date: Tue, 8 Dec 2026 15:50:55 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, KVM <kvm@vger.kernel.org>,
        linux-s390 <linux-s390@vger.kernel.org>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>
Subject: Re: [PATCH v2] s390/nmi: Do not forward service-processor damage to
 guests
Message-ID: <20261208145055.15006D90-hca@linux.ibm.com>
References: <20261208141559.31092-1-borntraeger@linux.ibm.com>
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
In-Reply-To: <20261208141559.31092-1-borntraeger@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfX3W+yaNrOfnW+
 M14QhGehwaFIiL2NWbftpgREN53FxpPzCQq9DxB8mrYehaU5bnaLWvP6susPyT18Qt1DH/7Hpvh
 dHR93A+SjafHa7rrpbZyKkYjXfEMhFTiA0aNVAaNVNGNOEAj8VbBmVdjeYKRTsjBG6pewbxDnwT
 DRChS0TbpPOH++VEHmk9w2Ct24S4CL3qRJES0aYNFNjwruQKJHUfKtCs3tw+caSsggS6TOVl1N/
 F7WuWJXGreqiE3tvv9rxsFamQIRe6aHW8qh65sfyFGQ7Utnl/JQ8kBL3XDSPMpWck1AykmG2Vwj
 ZCP1oIUfbQahQuaqw+c75+cGV0QGTOkM6yaWbI+hYVwZETcNfBrge//SeORwg/qgWwsYbYGg2KU
 CVgm7oWwLY0Q6z3UGR1QJfsp131w1ylG1ECad8zT6Q5c7u2GJPbqOKujo9/JI4ihtqHB9OeRGeV
 88/jmL2vO0tz/2UN7+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MCBTYWx0ZWRfX4sSsd+Z7LjrW
 7XzZvKMzmZqMn1vWgzzLwNMHyPD761Ysy8uG3toJs2Uok462/ti9FYYrHrk0CGyepSR1zKOPNme
 z8sk9s2nYB9F4IR04ZkGR67aAXNOoX8=
X-Proofpoint-GUID: _BErz2PZRN5D58oo7OznYEOAxsKBm70c
X-Proofpoint-ORIG-GUID: _BErz2PZRN5D58oo7OznYEOAxsKBm70c
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b181954 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=izRIDdrNvUSkmmcUKQsA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080050

On Tue, Dec 08, 2026 at 03:15:59PM +0100, Christian Borntraeger wrote:
> Service-processor damage (SP, bit 10) can be made pending at all CPUs in
> the configuration and refers to the machine's service processor. A guest
> cannot do anything useful with that.
> 
> While at it, update the comment so that it also lists channel-subsystem
> damage and move the comment closer to the definition.
> 
> Reviewed-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
> ---
>  arch/s390/include/asm/nmi.h | 9 ++++++++-
>  arch/s390/kernel/nmi.c      | 6 +-----
>  2 files changed, 9 insertions(+), 6 deletions(-)

Acked-by: Heiko Carstens <hca@linux.ibm.com>
