Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942686;
	b=0BwhqQwd+cirdX1jROQrh12Ak1+dYrnv4hbU4fXTshsNoZyH+dtCrPnqxk1edqFSY9Tm
	 JT6ws+MJ/fZNPwqV9t/Hib24aDQRORccLaAyeuOD90Rpd32f/mKAXBkazWLwm/U1psDE5
	 Kyo7gl1PQnKc6nmk7echvsuurNMuhKzczcw8reQBKKqZVYuis+97FpAvJUW0JqQEqlTmD
	 dI9XXSCC1Mpnz7QQaZEd+GR6ZDMI61tfsdaq9dnyv+ZXDrVskW7cHrGXxC9ySOSkxn1/G
	 +NvOTd2yh3PZcAM3a05+IETRrudWDj/srdlqvKeRt8AZ1RtppD3qjoDuOWxHqmY+j5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942686;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:Date:MIME-Version:User-Agent:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dNjE/Si7zPmhBXwazOTWW2iLuu2dSpev+fEG/E3KTtk=;
	b=h2EmGFk0GHmDfq3uJKZ28IRzZwH/RKylvkkTCVgXbLi5qLG4UdOesOakxCHXuyiWGVT9
	 eJQHyOewezr2KS0JlJmeNZrZFYq0cNjXHDXdEMh1IrrwJwfGbvROdLwaRRJkQZWihA2tt
	 mZf1c3rq6nsHMm0RJTKfKd8QBvnudO5e7E1R+1ACdW87SI+Rn3fajzRedxSY53ymRXWls
	 wp6WASVS3oDHCh883CcUaLRrf9k5SSjbDggrUA8I+9bosNYoLNJlnyId7/OkonlEYov3n
	 sdA+9QkJHbGIgax4ASsg+jYXHyc/eLpSI8pxKB/lJh8/hsQMXTuD6AeNtpMu5mqyy8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V1dwlk8j;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CF5606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 12:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V1dwlk8j
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9UBRe2661286
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 12:31:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=dNjE/S
	i7zPmhBXwazOTWW2iLuu2dSpev+fEG/E3KTtk=; b=V1dwlk8j5+4P3/9U679NXe
	EbX5s6UedhI3fccRi1bSdphpmPvwBC6cs/Us90vPFET07x3FWEEofpM9cxXPpT/8
	XaBDAaD7OQ3TWlii2I3eJb7QBKdgocV5Uil+j9nVPYdHONBkJpOBD7T4kb8bm2i7
	IS8hYa9zs70vQq+ayiZRHLOrcoLci/QSeRcze3WDsLtGVXRd7q6BkTtQ5/bO+OMS
	P/1FhIWDpGeBIZCIOh9vT2OP0OPDCdXJ09z6mmarim8HbDbmv956JK+o0MIhEQco
	+RXeeAt6GgolEMDVL4gUzqb/Z070A1cvh04J0NUWKhEhsCEsS1fP5zY70+/gCnfg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpm608s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 12:31:25 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9JK9P4005159
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 12:31:24 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvgr8y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 12:31:24 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMCVN3p30081750
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 12:31:23 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9884A5805D;
	Tue, 22 Dec 2026 12:31:22 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1E78658059;
	Tue, 22 Dec 2026 12:31:21 +0000 (GMT)
Received: from [9.111.54.181] (unknown [9.111.54.181])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 12:31:20 +0000 (GMT)
Message-ID: <a284e8633738bc91f4b34a1880f9dd8dfc6f5a4a.camel@linux.ibm.com>
Subject: Re: [PATCH v1 4/4] s390/pci: Report zPCI status without holding
 device and state locks
From: Niklas Schnelle <schnelle@linux.ibm.com>
To: Farhan Ali <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, gbayer@linux.ibm.com, bblock@linux.ibm.com
In-Reply-To: <20261221175948.925-5-alifm@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
	 <20261221175948.925-5-alifm@linux.ibm.com>
Autocrypt: addr=schnelle@linux.ibm.com; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 22 Dec 2026 13:30:20 +0100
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX7M3aJ4vtL30O
 H+kNrUUkjt9e9pcm7AW4jyF2P06N8ErqislowxhBa6YJDa5r49IH9t/X7sVQKl4WbVD63Xf6SHM
 EOdNtwrNirzRBP+G4ccLPh+8Hz/Pa5v0fuAodj5jKUQZYGWCelFvizk26V8xegPayJQM90ZJb1S
 HWrvvcGXIhTCSYF/PJOZdtzOriT+E1Q9Rjv8Ix3Y4Fhzw80JrOnf7D8+jGA8JuLS3wYKRrewaOX
 MjTuz4Sir0gwZAtBT9cSDYaCJXwu+wg+C40HpvwFUyXWO2xZ/jOHL84pBVPrbEGlc0Y7F0prBwP
 gua8NEcxxg/te5/En3FItpy8HW15MPee9Bp09Kw3nekm2PXk9QwLz7KapdC3d7WK1EojDI7LLhR
 zeJ319wMKsMvUodZj8U0nG1V/sgFg7KPagqVqeruOQaFMPTr/+6wj1/2aG5hm+xpxvVT06JLgdK
 eWAripQOVJ82cChvmOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXy0rSNKsBpWNd
 aI8bAz7zLBnUZ+cRH4J1QFR5pSqGuQH0wgzAXeert2CB/BSYcDDcZR4VTOQV8QVZonI9qPlCF7q
 3Dxj7+IHDMRbeV8ZTt4VN4grcJT7cdE=
X-Proofpoint-GUID: lLcZtUp1nyBHS7cS40Vvt9ow_KT4wTBq
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2a6d9d cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=Ns8DyaT7qbgM7bf7GbkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: lLcZtUp1nyBHS7cS40Vvt9ow_KT4wTBq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220033

On Mon, 2026-12-21 at 09:59 -0800, Farhan Ali wrote:
> Currently zpci_report_status() is called with the PCI device lock and the
> zdev state_lock held. The status is sent as an SCLP Write Event, which is
> issued asynchronously, but we wait for it to complete. Both locks are
> therefore held for the whole duration of the SCLP request.
>=20
> But this is not necessary. The report only needs the driver name and erro=
r
> state, which are protected by the PCI device lock, and the function handl=
e
> and id, which are protected by the zdev state_lock. The function id does
> not change for the lifetime of the zPCI device and the function handle ca=
n
> be accessed locklessly.
>=20
> Collect that information while the locks are held, and send the report
> after they are released.
>=20
> Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
> ---
>  arch/s390/pci/pci_event.c  | 16 +++++++++++-----
>  arch/s390/pci/pci_report.c | 38 ++++++++++++++++++++++++--------------
>  arch/s390/pci/pci_report.h |  4 +++-
>  3 files changed, 38 insertions(+), 20 deletions(-)
>=20
> diff --git a/arch/s390/pci/pci_event.c b/arch/s390/pci/pci_event.c
> index 2c790e0d35b8..27f97149369e 100644
> --- a/arch/s390/pci/pci_event.c
> +++ b/arch/s390/pci/pci_event.c
> @@ -208,10 +208,11 @@ static pci_ers_result_t zpci_event_do_reset(struct =
pci_dev *pdev,
>   * multi-function devices.
>   */
>  static pci_ers_result_t zpci_event_attempt_error_recovery(struct pci_dev=
 *pdev,
> -							  struct zpci_ccdf_err *ccdf)
> +							  struct zpci_ccdf_err *ccdf,
> +							  char *buf,
> +							  size_t size)
>  {
>  	pci_ers_result_t ers_res =3D PCI_ERS_RESULT_DISCONNECT;
> -	struct zpci_dev *zdev =3D to_zpci(pdev);
>  	bool mediated_recovery =3D false;
>  	char *status_str =3D "success";
>  	struct pci_driver *driver;
> @@ -297,7 +298,7 @@ static pci_ers_result_t zpci_event_attempt_error_reco=
very(struct pci_dev *pdev,
>  		driver->err_handler->resume(pdev);
>  	pci_uevent_ers(pdev, PCI_ERS_RESULT_RECOVERED);
>  out_unlock:
> -	zpci_report_status(zdev, pdev, "recovery", status_str);
> +	zpci_report_create(pdev, buf, size, "recovery", status_str);
>  	device_unlock(&pdev->dev);
> =20
>  	return ers_res;
> @@ -334,6 +335,7 @@ static void __zpci_event_error(struct zpci_ccdf_err *=
ccdf)
>  	struct zpci_dev *zdev =3D get_zdev_by_fid(ccdf->fid);
>  	struct pci_dev *pdev =3D NULL;
>  	pci_ers_result_t ers_res;
> +	char report_buf[512] =3D {};
>  	u32 fh =3D 0;
>  	int rc;
> =20
> @@ -362,7 +364,8 @@ static void __zpci_event_error(struct zpci_ccdf_err *=
ccdf)
>  	__zpci_event_print_error(pdev, ccdf);
> =20
>  	if (!pdev) {
> -		zpci_report_status(zdev, NULL, "error event", "no pdev bound");
> +		zpci_report_create(NULL, report_buf, sizeof(report_buf),
> +				   "error event", "no pdev bound");
>  		goto no_pdev;
>  	}
> =20
> @@ -376,7 +379,8 @@ static void __zpci_event_error(struct zpci_ccdf_err *=
ccdf)
>  		zpci_event_io_failure(pdev, pci_channel_io_perm_failure, ccdf);
>  		break;
>  	default: /* PCI function left in the error state attempt to recover */
> -		ers_res =3D zpci_event_attempt_error_recovery(pdev, ccdf);
> +		ers_res =3D zpci_event_attempt_error_recovery(pdev, ccdf,
> +				report_buf, sizeof(report_buf));
>  		if (ers_res !=3D PCI_ERS_RESULT_RECOVERED)
>  			zpci_event_io_failure(pdev, pci_channel_io_perm_failure, ccdf);
>  		break;
> @@ -384,6 +388,8 @@ static void __zpci_event_error(struct zpci_ccdf_err *=
ccdf)
>  	pci_dev_put(pdev);
>  no_pdev:
>  	mutex_unlock(&zdev->state_lock);
> +	if (report_buf[0])
> +		zpci_report_status(zdev, report_buf, strlen(report_buf));
>  	zpci_zdev_put(zdev);
>  }
> =20
> diff --git a/arch/s390/pci/pci_report.c b/arch/s390/pci/pci_report.c
> index 72ecabf7003c..761a2b80ce50 100644
> --- a/arch/s390/pci/pci_report.c
> +++ b/arch/s390/pci/pci_report.c
> @@ -100,12 +100,23 @@ static ssize_t zpci_report_pdev(struct pci_dev *pde=
v, char *buf, size_t size)
>  	return buf - start;
>  }
> =20
> +void zpci_report_create(struct pci_dev *pdev, char *buf, size_t size,
> +			const char *operation, const char *status)
> +{
> +	char *start =3D buf;
> +	char *end =3D buf + size;
> +
> +	start +=3D scnprintf(start, end - start, "report: %s\n", operation);
> +	start +=3D scnprintf(start, end - start, "status: %s\n", status);
> +	if (pdev)
> +		zpci_report_pdev(pdev, start, end - start);
> +}
> +
>  /**
>   * zpci_report_status - Report the status of operations on a PCI device
> - * @zdev:	The zPCI device for which to report status
> - * @pdev:	The PCI device associated with the zdev if any, NULL otherwise
> - * @operation:	A string representing the operation reported
> - * @status:	A string representing the status of the operation
> + * @zdev:		The zPCI device for which to report status
> + * @report_data:	Prepared report text, e.g. operation, status and pdev i=
nfo
> + * @report_data_size:	Number of bytes in @report_data to send
>   *
>   * This function creates a human readable report about an operation such=
 as
>   * PCI device recovery and forwards this to the platform using the SCLP =
Write
> @@ -117,30 +128,29 @@ static ssize_t zpci_report_pdev(struct pci_dev *pde=
v, char *buf, size_t size)
>   *
>   * Return: 0 on success an error code < 0 otherwise.
>   */
> -int zpci_report_status(struct zpci_dev *zdev, struct pci_dev *pdev,
> -		       const char *operation, const char *status)
> +int zpci_report_status(struct zpci_dev *zdev, const char *report_data,
> +		       size_t report_data_size)
>  {
>  	struct zpci_report_error *report;
>  	char *buf, *end;
>  	int ret;
> =20
> -	if (!zdev)
> -		return -ENODEV;
> -
>  	/* Protected virtualization hosts get nothing from us */
>  	if (prot_virt_guest)
>  		return -ENODATA;
> =20
> +	if (report_data_size > ZPCI_REPORT_DATA_SIZE)
> +		return -EINVAL;
> +
>  	report =3D (void *)get_zeroed_page(GFP_KERNEL);
>  	if (!report)
>  		return -ENOMEM;

Alternatively you could put the allocation in __zpci_event_error()
and save the 512 bytes of stack space but that leaks the alignment
requirement into the caller and would need an alignment check here to
enforce the interface. So to me it's not clearly better and both
approaches seem fine.

> =20
>  	buf =3D report->data.log_data;
>  	end =3D report->data.log_data + ZPCI_REPORT_DATA_SIZE;
> -	buf +=3D scnprintf(buf, end - buf, "report: %s\n", operation);
> -	buf +=3D scnprintf(buf, end - buf, "status: %s\n", status);
> -	if (pdev)
> -		buf +=3D zpci_report_pdev(pdev, buf, end - buf);
> +
> +	memcpy(buf, report_data, report_data_size);
> +	buf +=3D report_data_size;
>  	ret =3D debug_dump(pci_debug_msg_id, &debug_log_view, buf, end - buf, t=
rue);
>  	if (ret < 0)
>  		pr_err("Reading PCI debug messages failed with code %d\n", ret);
> @@ -153,7 +163,7 @@ int zpci_report_status(struct zpci_dev *zdev, struct =
pci_dev *pdev,
>  	report->data.timestamp =3D ktime_get_clocktai_seconds();
>  	report->data.err_log_id =3D ZPCI_ERR_LOG_ID_KERNEL_REPORT;
> =20
> -	ret =3D sclp_pci_report(&report->header, zdev->fh, zdev->fid);
> +	ret =3D sclp_pci_report(&report->header, zdev_fh(zdev), zdev->fid);

This needs to be folded into patch 3 (also noted by Sashiko)

>  	if (ret)
>  		pr_err("Reporting PCI status failed with code %d\n", ret);
>  	else
> diff --git a/arch/s390/pci/pci_report.h b/arch/s390/pci/pci_report.h
> index dd7b0b05001c..ca58754ff23f 100644
> --- a/arch/s390/pci/pci_report.h
> +++ b/arch/s390/pci/pci_report.h
> @@ -12,7 +12,9 @@
> =20
>  struct zpci_dev;
> =20
> -int zpci_report_status(struct zpci_dev *zdev, struct pci_dev *pdev,
> +void zpci_report_create(struct pci_dev *pdev, char *buf, size_t size,
>  		       const char *operation, const char *status);
> +int zpci_report_status(struct zpci_dev *zdev, const char *report_data,
> +		       size_t report_data_size);
> =20
>  #endif /* __S390_PCI_REPORT_H */

Since the only issue is really in patch 3 this patch itself looks all
good to me. Thanks!

Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
