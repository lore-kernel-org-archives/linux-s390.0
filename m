Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718585;
	b=FJBwOu6DS9ME0aG5hJJEtCQCDyqxMcTU8P1jvRff9fW6jF7POmXbznIFF+HtPqxeULDF
	 u0J1rFACxg46AJiJKg8TUlXFoyAv+wIzhN0FadrxLpfIk4bZ8elN3iwMemXysSvrYVJFr
	 wzzrOScAaNwuEjtpvGrvkYIyrW4A92E05UOduds58FTp6oTk4FNd1e8gvnWGtH6aGkLXF
	 M4mIoor3MK63zLTlPkxrk/bJspz4bM9Jl0j2G918TmEy7VUMbnmQeFRqvubyF2eS6Z8IP
	 ivdk353SmJDgE9l1HFTmz9hDT56ImLudjG49uDokmzedzmUJNtb+6iQ8mXkX5ykdmHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J6nWRWyHAcNac1XcamCG63Wt57k2PTBVFCEcSbbc8lI=;
	b=pKLkqqFLb0zaxHHxxfhPpb5Lp63WPG1IbaUwtwLUUqfWPpKAR2awaVf0qTvL1hYkyH2t
	 HcJXgw2X1Fv05ZnF4SQdTWFuiNDyhMfxuNR1xCcE+VxRKti+j3Riy/o/IkUphTYMQi/KV
	 c6Vp3KFWffmaLztx24sBvg6docQRGtw9oFuZ03t0Zm3jJToRFn3LKaMsYWiWQ67tOE+N/
	 +YQuDjHtazkA18Jka4VC/iXloNBhFNojjsNJ15lCDC4sPI3RCriUyH0M3TQnaJVlJBV5k
	 6q1xM+7YmUHYnapK58YAohCnGMkoFvNnhQldxxiUU3VmAJM/qtNqjJpzz2/l5oKBb5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iUofVn2e;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86010606A31D;
	Tue,  8 Dec 2026 08:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86010606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iUofVn2e
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUkGj1749176;
	Tue, 8 Dec 2026 08:29:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=J6nWRW
	yHAcNac1XcamCG63Wt57k2PTBVFCEcSbbc8lI=; b=iUofVn2eDmdujQfzTMk80a
	wWVqkT291Ep3syBCwUB+EdC6XgwXZUdW/h7U1wc8SNvK37VF5SxUsgrHKZRhNLQI
	MXMejYAbrXEcd3LqJv76VHeyHn9HIFU6Z4vuAcVvPF4D01WSgPOsdI8hFtu+8TJY
	2l3QzRiOQWSQg93W3gS0TQOsfk9/AvbeT7N7CfI9l//8Q0qi/l52lzPqbgVDZohd
	XjEBK2PLZZ7TR9iUYw0LV2CenXWyOMaRFqU/y7QmTxVQ6l8rwO9aRDLBc4bxZHGj
	Xhh3Zc7L8v5AjkovxsU+rT5luHMRiFu38Mw2vT/BKZCT7VjUKi2hUpAxi3BaVliA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7jbb0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:29:38 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B836jNl1872878;
	Tue, 8 Dec 2026 08:29:37 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h1dpy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 08:29:37 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B88TaBQ33424056
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 08:29:36 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A501058057;
	Tue,  8 Dec 2026 08:29:36 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1E47E5805D;
	Tue,  8 Dec 2026 08:29:35 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 08:29:34 +0000 (GMT)
Message-ID: <3c56fb83-9f87-4c21-a7de-2479b5fe84fe@linux.ibm.com>
Date: Tue, 8 Dec 2026 09:29:34 +0100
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
 <axdDtfjUWevtCBtK@seanjc-mac.roam.internal>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <axdDtfjUWevtCBtK@seanjc-mac.roam.internal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNyBTYWx0ZWRfX7oXrkvnpMy8U
 65eWq2wuQ1Aoeeg1er/rZDRoAIAK9D7vu14Qjf6VDBfmF4Qnp5NF0vSNV50Bhcmwd+ggb7KEsiw
 lmNGDaa9FAYgnUSFWnoABTU3Gcn9uM2kb63x+CzHpLPLZyoQoGCExV5Bv0IgXlXkR+DIEPVNrnt
 q/TEQ97liscXegPMPrBlWq0cdiHAOGgZg79OJRduOIcbZ9x2DP/ZzQNPQnarpOqE6hWqe/p0OGB
 kYwNuL2LmYIIuUp3AxmzLbMlGso4kf+Z6ewkGB8TbPB5HQZBCOVpVqqm8D78iPK0KVkSiSRpZUN
 LEPGqg5FaFIX5jvuWGwoE+RMvrTuFT6msBcqscImOuYD3F7sVOn5BgWZcoKo2Dl+PTiZdwHlQcL
 8GsjmvCbxi8TdA3OyilfY3lw+DigY2TqbOh5u3oU5q1cVCQfA3gCgTSOZnzH6cgT1KJzF+gyJRv
 sKPFve6fv++BI/s5qQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNyBTYWx0ZWRfXy/fpF86kv+xZ
 1TnnvTgW3dCrlKx2UzxjImpK4e6qXgKC1rOzmtLTqnankHRLRd4WyMy1Ay5SCOQNzghCGKEFFYJ
 z7DzSGFno9N452o44o3+A+DRsu2OIl8=
X-Proofpoint-GUID: FGD2c4bSujjY3xFvprbtR1SoupvTwDnu
X-Proofpoint-ORIG-GUID: 69XpUwgeMX1TyBKGiFoPHJbxIkqqxKM8
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17bff2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=hT_ze6XZ3eFaFjxcrosA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080027

Am 08.12.26 um 00:39 schrieb Sean Christopherson:
> On Mon, Dec 07, 2026, Christian Borntraeger wrote:
>> Sean,
>>
>> this was a new failure in CI for linux-next and here is a fix and an LLM
>> created s390 variant.
> 
> Ugh, my bad.  I looked at the KVM side of things because I was surprised that s390
> supported IOEVENTFD, but I completely spaced the selftest.
> 
>> The alternative would be to skip this test on s390 and write a separate
>> testcase for s390.
> 
> If you're happy with it, I'll take these on top.  The #ifdefs aren't too bad.

The test looks sane and it seems to works, so lets go with it.

ftrace:
  ioeventfd_poste-563485  [023] ..... 72132.138304: kvm_io_bus_write_cookie <-kvm_s390_handle_diag
  ioeventfd_poste-563485  [023] ..... 72132.138305: kvm_s390_handle_diag <-kvm_handle_sie_intercept
