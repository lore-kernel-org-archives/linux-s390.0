Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385847;
	b=cECJ6XoUn3m18m/NSzG7igI0OQw1tgbPVDyNCXCacMXGmEJzoTbxG/ChDcDc044RFJ+v
	 rSS0LZj03lNns+17YWoBB7l80mtIeOiInxtQComuLldR/ZVf8H4p41LGY5OnvhL7ZxxwP
	 23MYAiXQe1glZT9LIFB+MeFvmMHhwIFeTyzUf94QH1jPDy00gmoDiFhejcbx/H/fuxuPX
	 Gcy9YQt9MvywQqTXWLQDvXfeS4rsnlMPNarBuO7nS5uA4xH+vnWYBH+1potaedBujyqWq
	 3VdvW35fyE8Wi6chSIDcm8ku5FpHtrFuNN2z2sMail9OSk8/3HnfM+bFkSgmfnK8hyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=F8eITnYM+Unm9BeaDW7Yv/Bq2tOJOSUnRujmJGHV2Ao=;
	b=R9kNHKAe1WYi19mcLlHe5wcuAhsNCQv7quuqE6Gqa/ei/SMGn5+pL0OvuRHZrcWhmHt2
	 ZNjVppTR7jmZwCc6hYiDl7HX/nX8jdZlWWbxsV3khavho2AY8kcMUuB9AGxWOIjuQVgLx
	 1Tj1MiAVDPZcYXGDG+uTd7G/UCusmEzYbyDbncSuWfrYU4ukEO22OSZxmMmz0Ci6egQL4
	 E1CdIg+sWCLDg+GfigW8+Jmu388Vi+Ds/+qzywd6rdJ++vJYVr0cbIXqMkSNB4FWpw3E2
	 CCMIhxJI3JPMZoSYbPZK+VXgy34jWmuatelNSUz9P0Y6O5qJGnM5oDtHjvw6iC/F7EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KgPRLeey;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75DC606A322;
	Fri,  4 Dec 2026 12:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KgPRLeey
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYW6I2008335;
	Fri, 4 Dec 2026 12:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=F8eITn
	YM+Unm9BeaDW7Yv/Bq2tOJOSUnRujmJGHV2Ao=; b=KgPRLeeyyT+zgU2Qsc7NG1
	QWQtpskOqedSIpgHdKJIV/0WkXgbYN8CiYObEkxoE3/Wu54f0/f7cpbIiz7xyquo
	GoYgZMKVRoevTNRApwgVeBB+JxwcloChVm2tKsSy6h7y90oRvRDgTWv+rySTy15b
	po5RStwvCFitfQuhhu/Trcr6jtwN6fYLryU8GvaLazHp6lawba1Qnq/YZ24CpqRf
	I8MSLdJqMBRDgNFRcUzz1OsPvNPhd4Nx9kq/2ZI44hIeDGvxvDdclr63LB5XaEb9
	+OiM5anl0W49w7vfrG6YBld9hzMtU6l2XAe211iem61IG0s6D94fRgD27b0iT90A
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgesegh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:04:03 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJIKq3120301;
	Fri, 4 Dec 2026 12:04:02 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbngghncv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:04:02 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4C3wpK48955856
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:03:58 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8ED182004D;
	Fri,  4 Dec 2026 12:03:58 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3EB4720040;
	Fri,  4 Dec 2026 12:03:58 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:03:58 +0000 (GMT)
Message-ID: <4f120f27-eb15-43e1-ab7e-0dce475e4afc@linux.ibm.com>
Date: Fri, 4 Dec 2026 13:03:58 +0100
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
Subject: Re: [PATCH 0/2] KVM: s390: fix longstanding s390 debug feature bug
To: Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>, linux-s390 <linux-s390@vger.kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Steffen Eiden <seiden@linux.ibm.com>,
        Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>
References: <20261204091131.150681-1-borntraeger@linux.ibm.com>
 <41d428cf-657c-4668-9ec7-88935e4c9380@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <41d428cf-657c-4668-9ec7-88935e4c9380@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX5N0GwKlPZQF8
 j2JUjLSkZdCZirseFpmoL9JzXG4q2wqZgKhBW03iA54pw0N1vbQTWAkLH7df90x73HB+XuAHe1a
 0zZGd2eualGmiffGIH4ZQ42JL3qgl5ZTl/9hxEuZdy3SaYq0Ge3e65IUN+iSwRJNZ6RqU9zu7GC
 sun16h5NTKMMfhUry+lnM2UTJSF/89/i9aIbOY/BA8icjEMLWen17zP3XjBOG79TZimIwvjVGm6
 SOOZCHMBusOECiOSevz9nHm2HSwxXzvF3T7E8OWKvpc5ajd/yv6OABVULCChiz+QF0zGHnVlv1m
 Mtg68tEAFMKLo6tZYoYQ4L0YP+d2Zug6O6hUqypTZY8xtwmUJQAzhAMP/MzfLKZoheNwadekYhe
 /AFyjpGIS8DFW39NfPAUMS79EihHdD/Zmm9SPWXMm2zq5IiTLt9uC/3udAOL84RuFrmD9A+t6Mo
 kH2qUn/CQoZ/mG0NgUQ==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12ac33 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=9sX6_M-4v2sbAQ0Rk4wA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: sYtiwWIKrLj3NwNvrINrycnQWdLmFbZh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX+F6ea9q6TDyB
 nmTGpPxiKaTqkGEAwTGTnDsHdkbahonFQ+Utt9er5+kkB/vGmZMSeiMmfy0y19JECy9xQhweo1H
 OB0/lSrRG0uZ0YckYEJfnnfLeE4sZng=
X-Proofpoint-ORIG-GUID: sYtiwWIKrLj3NwNvrINrycnQWdLmFbZh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040046



Am 04.12.26 um 13:00 schrieb Janosch Frank:
> On 12/4/26 10:11 AM, Christian Borntraeger wrote:
>> There is a longstanding bug in s390 kvm that was already fixed by
>> the arm on s390 variant.
>>
>> If a process creates 2 VMs the s390 debug feature does not work:
>>     debugfs: 'kvm-<pid>' already exists in 's390dbf'
>> Fix this for s390 and change the arm64 variant to match the numbering.
>>
> Series:
> Reviewed-by Janosch Frank <frankja@linux.ibm.com>
> 
> Slightly OT:
> I'm wondering why we keep that separate from the KVM debugfs directory anyway. Why don't we use kvm_arch_create_vm_debugfs() like the other platforms?
> 
> Yes, s390dbf provides a nice framework but we're once again different and have two separate paths to get debug data from. Do we consider the s390dbf KVM files an interface we're not allowed to change?

We would have to re-implement what the s390dbf provides, including support for crash dumps etc.

