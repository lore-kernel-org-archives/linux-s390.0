Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727498;
	b=Kj9v9UXVXszGKOxn/ZiGBZVZIvx2LZtt9x+/2mYyqFLUSq2v3cfoseghT1JCpeI4O8Wi
	 2Agos0ZWXaeXDiLeOYXusPooMbqcScUvJBBTU56Blgraq2ddkw3sQWTfrfXf3feOU6+Xt
	 ApM/h/laeHVLx3n77tKohqptuGJ2OnvnDjrftZy7UPivqkhRD4gyi9wOwBtlq6EVfEzzh
	 WaHPWq4IBYsC+PitvphrlN9gYZ9ZK3/1HE+hmOPhu6R4ReNKyb31wefupM/AnY87QE4MW
	 ybLM4VlT/nvdEEaFDl2lIpKEA+HsvzV2LupKRvjHa9WxJgSnZYKNhZiYoCzi0/nGCpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kmSFwwgO6baU16WFyDWzkaFk8QvZu8IDZNZccX66I6o=;
	b=48kRXS3EYF/fLbognHPxxdFOJe0RSDFnXJBRhUow5k6t4hhQaPuPEsBhKAzR4ajoyvEN
	 +auKCQZNPHKyy/xvkRsBn/Rj698TtgcWP/Y0WeBLxGcqAex+6PtQ3n/uzX6W9yrCan37d
	 Q7sbtSSnUx5pJRkjRdwqXq/cFjT+MZQ0o3pJUVfzYdR0fYqRZdiuIOFSmenyLcz54sOkH
	 oKvZ+9cOMwDlsSEhOy3aZM63TCX6wIsJnqPcOXUvHkC8Aso+5lh+0mtbnj/B3vTIg5cT6
	 UNkDTA06MRqq3HmHJ9iyW8Tdf/FgKCrijVyUUxZ4mYEwGQkKbr5JVMyR0neJ0ypZEjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1HUwtz6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A9B606A335
	for <linux-s390@vger.kernel.org>; Tue,  8 Dec 2026 10:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1HUwtz6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76EE81F00A11;
	Tue,  8 Dec 2026 10:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727498;
	bh=kmSFwwgO6baU16WFyDWzkaFk8QvZu8IDZNZccX66I6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D1HUwtz6LVePugNmwyoPWto2Ij3D0Zi8YsDvQJVEFJ1Blp08igUzy/19GMFI5caRO
	 fuWrR7XD8yF3miWhYi4DRkJZrACg0LSjvdkjdlywNPEfi/i1pLkQTv57CgAGgAHR+B
	 zNcK27kZUwCXyOzOSliAwRn0FCTrT/NKI/tkS26wCUPXoIQGWR02XbrLKOs1iHewfX
	 ZJEk4YhEaEYJMjoiQFaZ6LArXywdUIc4StL4r/87fm9c6HZPSG2+lxd71vItMQ5bDa
	 9eOSHRQo/umfF8AgiHXt7Hc6i94GRMoDiczoYQBD+HmgWfQbdKcFf3KYIPCAxQEchy
	 X8QB3H+zz+DqA==
Message-ID: <sashiko-outbox-256242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] s390/vfio-ap: Re-filter the shadow APCB when a
 guest is attached
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason J. Herne" <jjherne@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261208103550.408508-3-jjherne@linux.ibm.com>
References: <20261208103550.408508-1-jjherne@linux.ibm.com>
 <20261208103550.408508-3-jjherne@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:58:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/vfio-ap: Fixes trailer cites a681226c675c instead of
  70aeefe574cb
--

commit 49b93d2bb8a902a6a75e1afb4ff3ced053d32413
Author: Jason J. Herne <jjherne@linux.ibm.com>

> s390/vfio-ap: Re-filter the shadow APCB when a guest is attached
>
> vfio_ap_mdev_set_kvm() pushes matrix_mdev->shadow_apcb to the guest
> without recomputing it. The shadow APCB is only updated by
> vfio_ap_mdev_filter_matrix(), which runs when the configuration
> changes, not when a guest is attached. A queue whose reset was not
> confirmed during the previous guest's teardown (reset_status is not
> AP_RESPONSE_NORMAL) can therefore remain in shadow_apcb and be handed,
> unreset, to the next guest that opens the mdev, breaking guest-to-guest
> isolation.
>
> Re-run vfio_ap_mdev_filter_matrix() before updating the guest's APCB so
> a queue that is not passable is never made available to the new guest.
>
> Fixes: a681226c675c ("s390/vfio-ap: handle hardware checkstop state on qu=
eue reset operation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason J. Herne <jjherne@linux.ibm.com>

[Severity: Low]
Should the Fixes tag cite 70aeefe574cb ("s390/vfio-ap: reset queues after
adapter/domain unassignment") instead of a681226c675c ("s390/vfio-ap:
handle hardware checkstop state on queue reset operation")?

The cited commit only refactored the existing reset status check in
vfio_ap_mdev_filter_matrix() into _queue_passable().  Ever since the
earlier commit made filtering depend on the saved reset status, a failed
reset in vfio_ap_mdev_unset_kvm() could remain in shadow_apcb on attach.

Citing the later commit can cause stable backport tooling to skip
affected older branches such as 6.1.y and 6.6.y.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208103550.4085=
08-1-jjherne@linux.ibm.com?part=3D2
