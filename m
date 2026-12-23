Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016751;
	b=rxDmCWRNPs+4er8PAF+ZfI/iq/7eYGfC4c/Aak+E5wrFN3coLlzh7h9da1zqS+/bDgok
	 +Uzp7vkzO+sf9ZsoqtEtk2T3+1yMiVDoujqoZY0KtZ4/uEa59YzD1M9uyS2cbIKdyE4GN
	 tU57wwOPdSnIBEufXbIunO9nC7m5vulg9DrYtOKr3uLKnVCFEDZ6YHCdzRK0FzAMCCUKk
	 sQlukDd59UOgPqUkNmLBammFzbsPX1PVRtvcNifAVbvkhB7rApCav3lOdWio30cTgQgnF
	 lnhbk4arnqF2RBzecPCRMrqMxYOsyjcFEYB/4EX/irwut0NoC5u5gZGw8XcCcKL/D6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:Date:MIME-Version:User-Agent:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MvQ5b/mzIhb6bb2mINGOX9p/mWDCTUgefLaovWTY93I=;
	b=4U0xVnZ3lBGoQPRbQBTxZ1TwVV5V9Cy+llAAAIPtijKYN2hXsxVO7OCoOtU+eByhuPi/
	 2B1mICPtvaUBZGIjWdK/jJnECDsU0KIRVW2RX3Zy4jhI/Z5OvIn4nVkclc8dSBRWdILzm
	 s/9SimYt3FZThXhDaNkWeUTfSbPitVv0eTSEAXXrCgzqz9ERaJLSll6UnTIoyHtZLyCw3
	 0ccT+QxcYaEHktI+dugqwwgPPKA2XTly6C7baY1/GP2oPs2rHEyDusubpM2oUoShsFb0W
	 A7a4/JXWRbVOQuUCJ7VE9GBCit7w6DHyprgtCQHOaHQSsWVweHKtc7m8rdrXVjbCxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="swtVT/SW";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ABC606A31A;
	Wed, 23 Dec 2026 09:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47ABC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=swtVT/SW
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN80Rt32982445;
	Wed, 23 Dec 2026 09:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MvQ5b/
	mzIhb6bb2mINGOX9p/mWDCTUgefLaovWTY93I=; b=swtVT/SWAnbI2kUfkK1omc
	eY2ku4GATjBaKyFRONpsQTztDom0mpFJvSEPhPSuMQzayYUQoI7b+4culpHxWPfU
	ltJ6cmVbKewW00TIC3Rud0YZ3WrQaeXTEDsK02pdvHbaetW0aftko0Alsj6d/EQc
	zC0YkbY6DKrJmBCvQLo0Sb5O31NxGiPu+xcGd45JIROVc7jQ4WJ5f0HgOYmcLQtX
	PlHT+TGIJdryLGfUxkkeSBZjtZ/s8k3MbOPne3P5AgTmzsHBjtc13VHYc1z65NsA
	w3bifptPTz2/an0s6+ZN8xQdlHnm7P89Alc2V2Pd07zVJmDClLkz9pCWgqP1Xq2w
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uexhve-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 09:05:48 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7o2wF1878110;
	Wed, 23 Dec 2026 09:05:48 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtk1ar-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 09:05:48 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN95ksw48300354
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 09:05:46 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6F21F58067;
	Wed, 23 Dec 2026 09:05:46 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4B1F358068;
	Wed, 23 Dec 2026 09:05:44 +0000 (GMT)
Received: from [9.111.49.15] (unknown [9.111.49.15])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 09:05:44 +0000 (GMT)
Message-ID: <aeb7ad83d7b0c9c2f6dac8bc3ec847599c3a0204.camel@linux.ibm.com>
Subject: Re: [PATCH v1 2/4] s390/pci: Set PCI device state to normal on hot
 reset
From: Niklas Schnelle <schnelle@linux.ibm.com>
To: Farhan Ali <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, gbayer@linux.ibm.com, bblock@linux.ibm.com,
        stable@vger.kernel.org
In-Reply-To: <212e37cd-7156-4915-aa18-ee8a73517035@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
	 <20261221175948.925-3-alifm@linux.ibm.com>
	 <8134c4dd8e393298b80e8b1a198a8b7bb05d8585.camel@linux.ibm.com>
	 <212e37cd-7156-4915-aa18-ee8a73517035@linux.ibm.com>
Autocrypt: addr=schnelle@linux.ibm.com; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Wed, 23 Dec 2026 10:04:42 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX2y2+JyWjW+Xs
 qJouSN7f38vxez9ZNVq2W+GFbzoP6My9/2pHIFIoBM00sp3ntaTtwngoax83CHn6ctQ0wbgHBQM
 Lao7FhzJJkFyvIc3D+BB088h1rzr1QDcMgSCmU9w0Bgf0d/x2TsSbQC7Y4se0FflFxwaeR5lSPe
 ysYvgJ3dIAMNPsRXMNWIujXYrd7CT4E4c7i24UcaEkF24OmTgGuJVybcRToyLgrFQjeik2t+pqs
 9eaNLHSGfv0k/eXLJIxHQIqLoFkx92sfiE/v+cha4vTztsqlMHcq9ml8K97Q2aO1ZkbJwTul6dL
 wAvvwnq2fS6QKPKcs4Bi9nNGObUtZNneawx0pqCUXG3hRDSrgrkwomYGvaICkqKPCs5ogawtT+R
 z0ZaaoWkuZP7EYpn1nM0XMVTuqs3E5q+1dUlSUKLs1oZWCNg2YZy21Xr0iiNZ+4wDSOt4uEZj9L
 NSrPyWU2kklZFXL3CSg==
X-Proofpoint-ORIG-GUID: Y1x73PRNrq7Zuh6e5rsOwOy6o0spU-O4
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2b8eec cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=WtBKy1XrqMkkMc7uoiAA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX5KLDEorgTE52
 C8KtpkOovFw42xLv345HyDiL8pVC93BqELYeqZp9jLHIsdu5cpKiqPQ68tDkH2nDN5YVQkdaXZw
 d+xpL3anb0QQAZtpoyULCDnqZWfDMxg=
X-Proofpoint-GUID: Y1x73PRNrq7Zuh6e5rsOwOy6o0spU-O4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

On Tue, 2026-12-22 at 10:52 -0800, Farhan Ali wrote:
> On 12/22/2026 2:52 AM, Niklas Schnelle wrote:
> > On Mon, 2026-12-21 at 09:59 -0800, Farhan Ali wrote:
> > > After a successful hot reset the zPCI function is back in a normal
> > > state, but the pdev's error_state was only reset by some callers.
> > > Do it in zpci_hot_reset_device() so every caller gets the same result=
,
> > > and drop the now redundant assignment in zpci_event_do_reset().
> > >=20
> > > Fixes: 9f240376d034 ("s390/pci: Store PCI error information for passt=
hrough devices")
> > > Cc: stable@vger.kernel.org
> > > Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
> > > Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
> > > ---
> > >   arch/s390/pci/pci.c       | 7 +++++++
> > >   arch/s390/pci/pci_event.c | 1 -
> > >   2 files changed, 7 insertions(+), 1 deletion(-)
> > >=20
> > > diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
> > > index eef10dd1beed..283eac13740b 100644
> > > --- a/arch/s390/pci/pci.c
> > > +++ b/arch/s390/pci/pci.c
> > > @@ -785,6 +785,7 @@ EXPORT_SYMBOL_GPL(zpci_disable_device);
> > >    */
> > >   int zpci_hot_reset_device(struct zpci_dev *zdev)
> > >   {
> > > +	struct pci_dev *pdev;
> > >   	int rc;
> > >  =20
> > >   	lockdep_assert_held(&zdev->state_lock);
> > > @@ -804,6 +805,12 @@ int zpci_hot_reset_device(struct zpci_dev *zdev)
> > >   	}
> > >  =20
> > >   	rc =3D zpci_reenable_device(zdev);
> > > +	if (!rc) {
> > > +		pdev =3D pci_get_slot(zdev->zbus->bus, zdev->devfn);
> > > +		if (pdev)
> > > +			pdev->error_state =3D pci_channel_io_normal;
> > > +		pci_dev_put(pdev);
> > > +	}
> > Sashiko says:
> > "Unlike zpci_event_do_reset(), zpci_hot_reset_device() is also called
> > from reset_slot() via pci_reset_function() or vfio_pci_ioctl_reset()
> > without checking pdev->error_state.  In pci_dev_set_io_state(),
> > permanent failure is terminal and only pci_channel_io_frozen may return
> > to normal.
> > On a permanently failed device, pci_dev_save_and_disable() skips
> > pci_save_state() while pci_dev_is_disconnected() is true.  Clearing
> > error_state here causes pci_restore_state() to write unsaved config
> > space to the device and revives it for future error recovery.
> > Using cmpxchg(&pdev->error_state, pci_channel_io_frozen,
> > pci_channel_io_normal) would preserve pci_channel_io_perm_failure."
> >=20
> > I think it's correct in that we should not allow this to get us out of
> > pci_channel_io_perm_failure, but I think the better solution vs the
> > cmpxchg() would be to not attempt the reset / zpci_reenable_device() if
> > pci_dev_is_disconnected() is true. This probably deserves an info
> > message too.
>=20
> Yeah I think Sashiko does have a valid point here. This makes me think=
=20
> again that this should probably moved to reset_slot() and maybe just=20
> call=C2=A0pci_dev_set_io_state() to pci_channel_io_nomal on a successful =
hot=20
> reset. It will keep the zpci_hot_reset_device() to only do a zPCI CLP=20
> disable/enable rather than worry about the PCI device error_state.
>=20
> Thanks
>=20
> Farhan

Yes I think you're right. I was hoping to have the error state change
in just one place but it's really not so bad since the recovery code
deals with it anyway and already blocks transitioning out of the
permanent error state.

Thanks,
Niklas
