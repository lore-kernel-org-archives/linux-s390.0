Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408706;
	b=a3uhenvHbkcGWPcIsETD4G7Dq8P9QobIZ96BNUWg4vpT3I12HH7SkmaN6175DaRcNdX5
	 Uz1jKFHMH9K1MtmkamOj/JF+1JqYfLeMdSo6xweAF+mbOS32f0fazedBqQmeFbMsJwUge
	 2jqvr2vymHqH5CXb7Ebcq/4Hn0YGnifM3ekYegj85p3nxx9UZgytS/SehzSQI7XT/Pkam
	 s4/yhpbdpaXy/kZFbguoqAgEFOeSt5TJWys0NJg+KRQBF0vd1fd027emcE2e10LN8hsXa
	 3EEj0HkJwVw8a10tkhy4y6gLMUWJtyMnv4JJwHWUTaQZGw0AgYg/Br52GVzHsWDit/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408706;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SMqyyYAo+UwBPEw1Dbg4fwfNrz5ftZZQVJwIEUwGtOE=;
	b=kmeLOxpEpx2Rc4JtzDT2bac+Pz0qCeHZI4XjZTYk4fdrMvfiNbfwW+Fh/6C7h8cf4ZkZ
	 HK1q/M9b9lRajFlZP7lkm8+w7Nh5GZJ6dvVFHIRU5OjpKHH4i1HhBiWVJmZoazlhxVVgi
	 FHYmqMbTgmw/WmJyZmSPeQ3j7gz/FxgPbGY8REW6mmC38twY0/Cho164RcXLFnhJqaN/5
	 TfssOkWapBxy9TzC5vEaGCYbc5CRO3EsA89O5wJBnoPdVpcdEudDo+Zrxte49kZo8HVEP
	 G+qMEgB3N2W5/pXLPDBRDhGK2xcCGedWyU3zhrvh8JdUPRmMdoPaDBB4URr/eddWyxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=feVDLZu4;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BFA606A31F;
	Wed, 16 Dec 2026 08:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38BFA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=feVDLZu4
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20dvZ2335869;
	Wed, 16 Dec 2026 08:11:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=SMqyyY
	Ao+UwBPEw1Dbg4fwfNrz5ftZZQVJwIEUwGtOE=; b=feVDLZu4FCQZ3KM+eLBulS
	/R6kPsZU0H0N5422SPPb9HQN0F9YJ/QwkmRMLD5rVNhWWOQcCW+H8CpqxPZKrX7J
	cwnm6Xp8sqsBEOWd2Cf3bfX/+3t8AK4mY4gJow4Huu5L/LhKeM0TWW/GRdMEX7Qs
	PmwOU8O3oj3THEexqWwxAPai6pldBGPQrCQmUVyfRslQELlRCb1lHVaWr03zoXyQ
	FWkZvr4Ldu+z4YuvaNLHbHuBjdqOZQGopy40enSVCd86oSlBPiUd4XsN948z7ijL
	WKGisax0BTA7T23EatrWCGhY0F3sl5+3E7624Kbc2fr2h8Dt9/Cb00wv/FVa4TpA
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbm49r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:11:41 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7Blhm3265767;
	Wed, 16 Dec 2026 08:11:41 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptce4t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:11:40 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG8Bdci16908986
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 08:11:39 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B518958069;
	Wed, 16 Dec 2026 08:11:38 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0113A58060;
	Wed, 16 Dec 2026 08:11:37 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 08:11:36 +0000 (GMT)
Message-ID: <d38f925b-ff99-4d34-a9fa-0df81defe87f@linux.ibm.com>
Date: Wed, 16 Dec 2026 09:11:35 +0100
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
Subject: Re: [PATCH 0/2] fix new ioeventfd testcase for s390
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, KVM <kvm@vger.kernel.org>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>, linux-s390@vger.kernel.org,
        Thanos Makatos <thanos.makatos@nutanix.com>,
        Stefan Hajnoczi <stefanha@redhat.com>,
        Halil Pasic <pasic@linux.ibm.com>
References: <20261207115051.152083-1-borntraeger@linux.ibm.com>
 <179737525000.22753.6712548049480607864.b4-ty@b4>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <179737525000.22753.6712548049480607864.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: lwl_bXKKelOm81oCzAxOPTgzLDHrsu8h
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b2247be cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=NEAV23lmAAAA:8
 a=De6xp79f_Re4NtXmM_EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX3G654J6ItDMo
 9ZZrOFT203FrgSVYESaLikEcwQPMVGr5RTX1oJzMmZC1WWRmIupgLUqVOP90plKJ/bcGlt/JlQ0
 B3UGIVTuONwdJH9QEFVpqGut4P2jscr2J/pmkv+GM4r0D63lSFQf1AKG8g9BtJe8dpgCSmxUUSw
 4mOTjFbPJ8Voo3FgcO2/zwNsF2xX1Ou6oZMUAPh9FwEwD0RVrbsmFzas1KYsGCsBvMc0ZFSwxvp
 uHpeTIs16PtBYGM0MxiG8D1rMXfD6DFvFmrs6iQ3tEzIUxM60/OeTTICS8htibWw5kYNFK8bljp
 EPXy3JHSHn32B3gtu38di4h95+uZVS0r/uI8T8Mak0O4mOsJFKqiDv7ptE8xu0ouGNUiE1uru5o
 4FD8sKhEvomoopAvS7NXTpbOJcFB4s5aYaz9GDiyHCtQmytQmmz5L0wsyZSkyzMVF4lE+0Dn1w9
 FPokSdFppMkgTwe6cyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8OmdoE6TQtge
 KQRuV4LWm+1jsDU48wWSLhvFa08wlO2dqzWAUfsOnMgR2/0oZS2TKv0AnyWj+YmwKgQGv5m/kVf
 JHR5LjS6a/J65xla9MbXL+9/9iCCmUo=
X-Proofpoint-GUID: pIh5x5Fxbg7z-paiKSzK1tpKsJeAHehX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031


Am 15.12.26 um 23:54 schrieb Sean Christopherson:
> On Mon, 07 Dec 2026 12:50:47 +0100, Christian Borntraeger wrote:
>> Sean,
>>
>> this was a new failure in CI for linux-next and here is a fix and an LLM
>> created s390 variant.
>>
>> The alternative would be to skip this test on s390 and write a
>> separate testcase for s390.
>>
>> [...]
> 
> For the record, applied to kvm-x86 generic (sometime last week).  Thanks!
> 
> [1/2] KVM: selftests: Use UCALL_EXIT_REASON in ioeventfd_posted_write_test
>        https://github.com/kvm-x86/linux/commit/0038a05f9578
> [2/2] KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on s390
>        https://github.com/kvm-x86/linux/commit/5a6d05a6b8f3
Yes, this is fixed in our CI since december 11th on the next kernel. Thank you
