Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382314;
	b=teFcUepXLi8xhMVQqrt8X8onL6Qe04JLEgzqgLCm2zPVvvHhdDZOdzd2IKOUOl3PAA7j
	 vQTWzm6rgcu3Ljo7IUCMBrGNjTTWF/nDkr1vO6f/d6wHeiw1L7F3p9JOQSuWOBxyGrrxI
	 bjYLc8Ht19F8ehnrJraRqI/4UMLQZUvJlLBFN8dWVRJX6dzWUyk+eq9+cGxRbDnNSbO7z
	 Kwtcrs3jHAVfEMO8AerFDxZ0Vxy1fOd7IgcyxnneM50EinxK9+s3e1rQTsI9oElVbz1MS
	 eG89DUQ0CmQ399bogBv9xswwi5+awIQ4iSNYFyFw14yR3+XnE7uvUsfRDxvKMUm7N+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b7uJ6bjiiet+N1srp0KJajBHAc4PrBRWpaRdX6nAzxA=;
	b=RggnLRaN3KGkeFNsVBxkrkJNI7Eo2mA5FcBWDy4ijPsiMpKGUZrMwbAFGtZ0yk5lbvlV
	 dcfWNSMNLrTcAayuA4bLwPPVDcqRLNJYjxHg+5vaDNITiIu3ZMnAYIg3C4OmxTskxNGA3
	 JAPQu1FG8OKqLCY8aN6jzsbQ81oG8CCDtlPhkwttVsxtHEXbGFEMpHqH46/T4c2k2aWzr
	 Ue5VNplSWMmxKjGz5YvtJ0cY+gTFyKHavhcejjYOXt44MbSLymGkiVDpzWSNxSVHhhGhu
	 aVjqdH+mkrMFaXfyCOLJ8I1723+qqlz6ujFw4t3fZnF5VZg/ay3U40i79w2tznRedgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kl90Ck79;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD81D606A334;
	Fri,  4 Dec 2026 11:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD81D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kl90Ck79
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45ZSFB1247480;
	Fri, 4 Dec 2026 11:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=b7uJ6bjiiet+N1srp0KJajBHAc4PrB
	RWpaRdX6nAzxA=; b=kl90Ck799zQ1yz6foacjJaNI5k8SqIBD3m5L3FhLpDTRdf
	UBDqnZluUexOxCFoXJPwc0LXc8Z2T2VsPprsF9YJsSLBOTEjytitYxiK/Anh2YCz
	fNvG7L/qHKGTXtk9LcukV2huVnGHuDof3K4BKFH7w0DKee5dc1FuscxruHNm0nDf
	PAQPjvjDOI13fUJCuxKc6dDuRVUgSOu1b6lJ2BSUGz0ouozRmh7wgXEyqisFNO9H
	fnZ8Cb1TpGQAnjSrlQlY7zK77lXZqJju7dd2P4iPimf4b22VB4e73Vn9GQY1/bEB
	wJsg5S+wqk1D/IhEx99V+u6IQaZf1eQGWC1HbqYQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqghh3wg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:05:07 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4AjO181249673;
	Fri, 4 Dec 2026 11:05:07 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1n052-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 11:05:07 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com [10.20.54.105])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4B53jd30212756
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 11:05:03 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4167F2004B;
	Fri,  4 Dec 2026 11:05:03 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D775B20040;
	Fri,  4 Dec 2026 11:05:02 +0000 (GMT)
Received: from osiris (unknown [9.111.44.9])
	by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 11:05:02 +0000 (GMT)
Date: Fri, 4 Dec 2026 12:05:01 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: Gary Guo <gary@garyguo.net>
Cc: Jan Polensky <japo@linux.ibm.com>,
        Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Miguel Ojeda <ojeda@kernel.org>,
        linux-s390@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v1 1/1] s390/rust: Use -Cforce-frame-pointers instead of
 -Ctarget-feature=+backchain
Message-ID: <20261204110501.18582A9d-hca@linux.ibm.com>
References: <20261202163721.2587240-1-japo@linux.ibm.com>
 <CANiq72mbU5Tkb9BW4W2UNa-aJR+W6R6w2Gj5vbsq_2it0JyVWQ@mail.gmail.com>
 <DNAESICFLPTB.1WNSVCP5H9PH1@garyguo.net>
 <axHOn0zBYPZVwam_@li-276bd24c-2dcc-11b2-a85c-945b6f05615c.ibm.com>
 <DNBFVLGLPA40.5ZXZNDBQWWUB@garyguo.net>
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
In-Reply-To: <DNBFVLGLPA40.5ZXZNDBQWWUB@garyguo.net>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: a9N8jlUBNRZGYAwTgoUgRSXce72zCupY
X-Proofpoint-GUID: mcbCWv86GoWeLK3hdxUqtxLdq3DrDJbg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX5uF7KfofsmYE
 iDV/a/xIDXdk6GbOxYC1pfFfPDbQz5tXs/sBO9XEkhIZ4Fib+7n7pE/0z8qIVwLI4zfAazW/Lqc
 ouVfho3ECeBdjZyXvW+nQipeMjbdJHHJkooBaC0eu028b6TIiklqjJ3Apek93z25pmHaDfvq2pZ
 sMcwBoWHPGlkyV88N6qop2xO8Eyq8CJ/cGmGIAnFNCCX5nzJA03nSeWl3PwUck4/ccaSzEeAbTJ
 ZJTM//502/1Obdk4C56ITBqAiQc8q/pHrcrodP3v1WTNHxRha6NGIXZyS7L3the/1xr4pJW5uH4
 EFDIPJC/et6c9gON00ZudJrwA8BdTspcjEfM+StnE30UnXrHjgFENG4PzLIHnUUnIZOj/cns9Bc
 IkFW8DjvI5XgBxapinU0gpC9xwd1IK6ky7HvHYVORaJ2bSNnEsm8wu3Afr7dTrpPT1/tY+zmAX0
 GSTT44ZqlAzIxIV8u9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9Y6y7CjWfh9C
 /1Y6tzLmzsqlQomCSrwT1DlfhppDeZwqVNwa/LTklxJzbAS0mknAHp5KEWTYB9dcNl6EaOSeTE0
 6/ztZkP+dUo9S7/bD2k8byEVfCQUk28=
X-Authority-Analysis: v=2.4 cv=Uc7E26SN c=1 sm=1 tr=0 ts=6b129e64 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=RO-eC0lLOilRCpf-rp4A:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 phishscore=0 malwarescore=0 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

On Thu, Dec 03, 2026 at 10:09:06PM +0000, Gary Guo wrote:
> On Thu Dec 3, 2026 at 8:18 PM GMT, Jan Polensky wrote:
> > On Wed, Dec 02, 2026 at 05:05:23PM +0000, Gary Guo wrote:
> >> Or switch on probe so that as long as `-Ctarget-feature=+backchain` is
> >> accepted then still pass it.
...
> > Do you have a preference between the probe (as above), a version-based
> > switch with rustc-min-version, or just raising the minimum version?
> 
> I think keeping the backchain probe isn't a big deal even with warnings, but
> incrementing minimum rustc version for s390 sounds reasonable too. Ultimately
> it's up to the s390 folks to decide.

I'd prefer to keep backwards compatibility for the time being. Nothing
is really broken currently. We can still raise the minimum Rust
version at a later point in time, when things have settled down.
