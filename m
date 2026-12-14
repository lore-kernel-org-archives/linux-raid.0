Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=69.49.111.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212572;
	b=AIdlRXngXla6au+NaENiZeGXlENXt1hyXZsBFM4DtvVf9LFzlQcq8iXxHkvwkyby6cB5
	 QcZwS2oXg6vNnnTuMedZcAPLTn3Cy53MetoUHl0yz6y0BesOPLIvyFpxmKCGmH1mCeCs/
	 fwmseGps8deZeJyyo8GsGpY/gLj4ySI8NePt9M+MQ7NMKM8O/88MgD0zEA4Llkpvoo/Hp
	 TNtuwHZfKNa0FWnxYS0HNrcYX0+uieKndORSLwy017zjVRToJXwrASqGP2hvQ1bIWkFf0
	 htqyyrv+//bzQAGHo4GayyBRLC3tnY6xRx3JY+L8EhoQzQRqhOMxwrOOSY7Ov2TUc/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212572;
	h=DMARC-Filter:X-Authenticated-User:DKIM-Signature:DKIM-Signature:
	 Feedback-ID:Received:From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Rspamd-Status:
	 X-Rspamd-Result:X-VADE-SPAMCAUSE:X-VADE-SPAMSCORE:X-VADE-SPAMSTATE:
	 X-Origin-Country;
	bh=WBNsi5iZU0yz6eAFQVHtUW662I6ztnuJDRnrrHE0/j8=;
	b=CEAq7PyHCovfYoZeyg9fJ/GQSoCkoWKTJeDJo7PL5WZCkwmKOP50MAPUrZujB1+RFyvp
	 ma97I309GCCXV/O1lIEvnStXAiVNZ3puzX2/+PzT3hNRfR3kXYnYSjGI6M3Uv7XWzjPLH
	 SyFGDL9gJ+G06KQLDg5zssDL6Vy18uIL9zFSQiY+VRHtnMe6aTdJLkZyZHYct/qO9JnrL
	 Q2Y2zsVQDIfGYmvQT0VZN4qqT//xfwLQQipcWxOcjLTwskrZn5pCwjA00Bt9kx7o48Hc3
	 LBIOJbw7MJ2obrIeJdrcqYJzdo8UUQZvbjFMAx0tw3Q7KSLzURxh/FrknOtIy3+s3uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tbaytel.net;
	spf=(null) smtp.mailfrom=tbaytel.net;
	dkim=pass header.d=mailc2.megamailservers.com header.i=@mailc2.megamailservers.com header.a=rsa-sha256 header.s=hmail header.b="jCjs1/mX";
	dkim=pass header.d=tbaytel.net header.i=@tbaytel.net header.a=rsa-sha256 header.s=hmail header.b=jNWN5Q1f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=69.49.111.75
Received: from mail175c2.megamailservers.com (mail175c2.megamailservers.com [69.49.111.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78246606A31D
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 01:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78246606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tbaytel.net
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=tbaytel.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailc2.megamailservers.com header.i=@mailc2.megamailservers.com header.a=rsa-sha256 header.s=hmail header.b=jCjs1/mX;
	dkim=pass (2048-bit key, unprotected) header.d=tbaytel.net header.i=@tbaytel.net header.a=rsa-sha256 header.s=hmail header.b=jNWN5Q1f
X-Authenticated-User: gkajmowi%tbaytel.net
ARC-Seal: i=1; d=megamailservers.com; s=mailtor; a=rsa-sha256; cv=none;
	t=1797212564;
	b=MlIVF2ez9CwV9kC/exMEwGm+rDJYq4muqiCsVR5NULyFmY6UfmlrhVc/tsI29Obi0Lk+
	 zjcflO/efpmXwrzPVr4p8LR5wYSA41lQu8SAlqkwBHwK4asBy84it6lo2+6+PfXhjuaHp
	 3gDL7BPAtMp7euclRZpLy49w+g8XQGREoU=
ARC-Message-Signature: i=1; d=megamailservers.com; s=mailtor; a=rsa-sha256;
	c=relaxed/relaxed; t=1797212564;
	h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=WBNsi5iZU0yz6eAFQVHtUW662I6ztnuJDRnrrHE0/j8=;
	b=Yy2E98NwToqIEW5WMz7V6Nv/0Cd7HEebBmNWKxqQYOu8ONZEdAQyenN3vHLcwJQIFIOg
	 u788eE5dLxDY0T+8EPmt1dM6+5TQHRT/SezYlayxiv1eFcgZhVaU77Pom/2WExWcNf3Hz
	 vmobkU5toxc4LqVlUDa0tVICXtfK+x9+xs=
ARC-Authentication-Results: i=1; mail175c2.megamailservers.com; auth=pass smtp.mailfrom=gkajmowi@tbaytel.net;
	arc=none smtp.remote-ip=173.75.145.192
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=mailc2.megamailservers.com; s=hmail; t=1797212564;
	bh=SDYIfA6Hrp3uKQAGKvgI5OOsvtaKEbp43V0+e/ygGtw=;
	h=From:To:Subject:Date;
	b=jCjs1/mXEmiKQitnACwARJrsokIPVodJ4f9hgHrxWeOUcnZ9BqaJ/eXdtxbUxfK+h
	 WFqa4zKQK3ZoTFmtw1ss4U80/UoXKVRhSbpyFCHeJcsP+BBqhEmboxmYUqpPieuw6f
	 NWcO2V68xg2pU6fhQMWFy5n/pTDLoYf+wQOwZ4hm0rskR7o3b0Cc86gXjyK5s/COv3
	 rNqnxWcvhAaHxYEltau1CMBY5CTGPJqyHDJb0p/E+cY+Ktvq/7qj988/4nEQb4mjEz
	 5Yh8iP1yZS/R1a95Xrg5aCJvE+xEiG0tqTCE0cOvgm13fmap4TqivJ4vgjOlQKfItl
	 wNOQj3d8M0ZRA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tbaytel.net; s=hmail;
	t=1797212564; bh=SDYIfA6Hrp3uKQAGKvgI5OOsvtaKEbp43V0+e/ygGtw=;
	h=From:To:Subject:Date;
	b=jNWN5Q1f4dqqqJ/UtiDDz/X7PpfemSyUrlrlI3LjYhQCNPhhSU/9CU6cFHw49T65Z
	 A+C3t34c2Q/HEPFofnf2ZwPc2QjmlBXIb8N/bbxG82rBqEtku2kcQeg5OPBWmdso8i
	 WUUbFgkXNanqy6ATqXVg7cuXYxZ1BWhOC0CTbrk0o4xC+lsC0hq62kHopZbIfukxwc
	 fY+/AGnN/FM8RA6pD6yXhU32CG/yNn/1nXFRrEBJLHvVVAIbyww2lguZwurvH7ahQa
	 w9hZQjZ1Zm82lgHQhNWQDyIlSxGbRkzbRtt1B6qRVZ86ygUQNfO7B0cuIwoAStR980
	 oDxBUou+D0GWg==
Feedback-ID: hid-02881:stype-relay:fwd-no:02881-relay
Authentication-Results: mail175c2.megamailservers.com;
	 auth=pass smtp.mailfrom=gkajmowi@tbaytel.net
Received: from ubuntu-desktop.localnet (pool-173-75-145-192.pitbpa.fios.verizon.net [173.75.145.192])
	(authenticated bits=0)
	by mail175c2.megamailservers.com (8.18.2/8.13.1) with ESMTPSA id 6BE1gdE63337266
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO)
	for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 20:42:44 -0500
From: Garrett Kajmowicz <gkajmowi@tbaytel.net>
To: linux-raid@vger.kernel.org
Subject: [ISSUE] mdadm will assemble an array with incorrect constituents
Date: Sun, 13 Dec 2026 20:42:38 -0500
Message-ID: <2156523.VLH7GnMWUR@ubuntu-desktop>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Status: No, score=0.40
X-Rspamd-Result: default: False [0.40 / 6.00];
	MID_RHS_NOT_FQDN(0.50)[];
	MIME_GOOD(-0.10)[text/plain];
	SCAN_INIT(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:701,asn_org:"Verizon Business",country:US];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_COUNT_ZERO(0.00)[0];
	FROM_HAS_DN(0.00)[];
	SCAN_DONE(0.00)[1ms];
	FROM_EQ_ENVFROM(0.00)[];
	MISSING_XM_UA(0.00)[];
	LOCAL_OUTBOUND(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	VADE_SPAMSTATE(0.00)[clean]
X-VADE-SPAMCAUSE: dmFkZTE5sjX7boqu7/kx4PPKoOWMBxTZGw65RCAJ9hw7EzbgovRZr+CGutC+n1QJudS6dHNcAOlegTiK9+hW6C+cmcDkVzeK5nC+bL6obKNERHE6QIx8jPhIwHp4wIOtx5F/6ERLnd631c/d4dt4Aq3c70Yr2NP5kynKRvANdVBE2DP6JzEof5JoGcBgMlb43H5PaP+Efo9RawvodeINdZs4VH/TxdZd8ddeW2pLIbqwb/31NEq+YEYqem42gOEIlLJXgP/kO639odiRr9Lbt6M6StcdFdMQeiZAtxHzMDfVfvSMFJW625QXpSlDBDzohcR0ha/qS8pHeDKjfEGFH8XRuNJGY7LFin3YBatJu1Tx/w9tTLjGYPRol9/sjUf/suhduM1mG6qCtLl92r+H0aMpDhiix3G5fZ3TQPN5oMrrFXX8phTHXmuRt3nE43pBmhMKLsd+imUISmeK+tp2A4YixIHgo5y9CKEfpeqFNbdQ3Pf95FHnmpA1Wsb+Qq3lX1dS6MysDpX/s6E5xEBn8XbJOS8Xg1D5/bUSmEsO6ZRt45HMIOrpF2DSnG+4fhLvU5RH0X86dXJs0kEtgL/4UM5x3UaDXoAo4Yz6BM5W6k2n2hi9M10w75OCzWbFjaTk64hJlxHHpk5FOnOCsl3GfeNMenPyWaTxAsahKiP9XRf1kV6MPw
X-VADE-SPAMSCORE: 0
X-VADE-SPAMSTATE: clean
X-Origin-Country: US

I have a RAID 1 mirror which, as a result of a complex set of bug interacti=
ons=20
spanning 10 years, ended up corrupted during an upgrade to Ubuntu 26.04LTS.=
=20
With the assistance of AI I was able to get the array online with trivial d=
ata=20
loss. The process did reveal several issues which may-or-may-not qualify as=
=20
bugs, including in mdadm and the md subsystem. I mention them here in hopes=
 of=20
consideration and appropriate remediation so no one else will encounter=20
similar issues.

Rather than dumping 300k of text here, I'll refer you to the related Ubuntu=
=20
bug report her which includes a complete analysis:
https://bugs.launchpad.net/ubuntu/+source/util-linux/+bug/2190910

The crux of the issue appears to be that 0.90 superblocks can be equally va=
lid=20
the the whole disk as for its last partition. That is, mdadm can have diffi=
culty=20
telling the difference between /dev/sdc1 and the whole of /dev/sdc. Reseemb=
ling=20
in that situation means that reads can occur for blocks which are 2048 bloc=
ks=20
off from where they should be. This reads as corruption and attempts to fix=
 the=20
issue propagate corruption.
Per the AI analysis:

=2D **M1.** `Incremental.c` 281 calls `remove_partitions(dfd)` on a whole d=
isk=20
because of a 0.90 superblock that is equally valid for its last partition.=
=20
mdadm should refuse, and log why, when:
  - the device is a whole disk that currently has partitions; and
  - some partition's 0.90 position coincides with the whole-disk one: `star=
t +=20
(size & ~127) =3D=3D (N & ~127)`. This holds exactly when `start % 128 =3D=
=3D 0` and=20
`(start + size) & ~127 =3D=3D N & ~127`, i.e. a 128-aligned partition endin=
g in=20
the disk's last 64 KiB block (here: sdc1 =3D 2048..end).
=2D **M2.** Refuse incremental assembly, or require `--force`, when the 0.9=
0=20
`this_disk` major:minor names a different device, in particular a partition=
 of=20
the same disk. Pre-incident this would have read 8:33 for `/dev/sdc` =3D 8:=
32=20
(inference, =C3=82=C2=A73.5).
=2D **M3.** is Ubuntu-specific and inapplicable here.
=2D **M4.** `mdadm --create/--examine/--detail` should warn on 0.90 metadat=
a=20
whose superblock position is ambiguous (the M1 condition; with GPT the last=
=20
usable sector is N=C3=A2=CB=86=E2=80=9934, so it can hold when `N mod 128 =
=C3=A2=E2=80=B0=C2=A5 33`), and=20
recommend 1.x. 1.x records `super_offset` and is rejected at the wrong offs=
et=20
(mdadm `super1.c` 2235, libblkid `linux_raid.c` 224).

Please let me know if I can provide any more useful data.

=2D     Garrett


